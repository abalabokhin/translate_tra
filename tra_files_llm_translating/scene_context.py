"""Collect source evidence connecting BAF conditions to display and dialogue text."""

from collections import defaultdict
from pathlib import Path
import re

from baf_parser import baf_responses, calls, render
from weidu_usage import tokenize

OBJECT_CONDITIONS = {
    'DEAD': 0, 'NUMDEAD': 0, 'EXISTS': 0, 'INPARTY': 0, 'INPARTYALLOWDEAD': 0,
    'STATECHECK': 0, 'GENDER': 0, 'SEE': 0, 'DETECT': 0, 'INMYAREA': 0,
    'ISVALIDFORPARTYDIALOG': 0, 'AREACHECKOBJECT': 1,
}
ASSIGNED_START = {'STARTDIALOGNOSET', 'STARTDIALOGUENOSET'}
NAMED_START = {'STARTDIALOG', 'STARTDIALOGUE', 'STARTDIALOGOVERRIDE', 'STARTDIALOGUEOVERRIDE'}
DIALOGUE_CHANGES = {'SETDIALOG', 'SETDIALOGUE', 'STARTDIALOG', 'STARTDIALOGUE'}
GLOBAL_WRITES = {'SETGLOBAL', 'INCREMENTGLOBAL', 'SETGLOBALRANDOM', 'SETGLOBALTIMER',
                 'REALSETGLOBALTIMER', 'SETGLOBALTIMERONCE', 'SETGLOBALTIMEREXACT'}
LITERAL_ID = re.compile(r'[a-z0-9_#-]+')


def literal(tokens, kind='string'):
    return tokens[0].value if len(tokens) == 1 and tokens[0].kind == kind else ''


def global_key(call):
    """Recognize literal GLOBAL assignments/tests. LOCALS need an execution context."""
    if len(call.args) < 2 or literal(call.args[1]).casefold() != 'global':
        return '', None
    name = literal(call.args[0]).casefold()
    if not LITERAL_ID.fullmatch(name):
        return '', None
    value = literal(call.args[2], 'word') if len(call.args) == 3 else ''
    return name, int(value) if re.fullmatch(r'-?\d+', value) else None


def required_globals(triggers):
    if any(call.name.upper() == 'OR' for call in triggers):
        return set()
    return {(name, value) for call in triggers if call.name.upper() == 'GLOBAL' and not call.negated
            for name, value in [global_key(call)] if name and value is not None}


def script_actions(tokens, executor, actors):
    """Follow literal action overrides and cutscene executors."""
    for call in calls(tokens):
        name = call.name.upper()
        if name == 'ACTIONOVERRIDE' and len(call.args) == 2:
            yield from script_actions(call.args[1], actors.target(call.args[0], executor), actors)
        elif name == 'CUTSCENEID' and call.args:
            executor = actors.target(call.args[0], executor)
        else:
            yield call, executor


def gender_label(actor):
    return f' [gender={actor.gender}]' if actor.gender.upper() in {'MALE', 'FEMALE'} else ''


class SceneContext:
    """Describe observed paths. Script scheduling and dynamic selectors remain opaque."""

    def __init__(self, usage, inventory, actors, source_label):
        self.actors = actors
        self.names = defaultdict(set)
        for key, entry in inventory.items():
            for site in usage.consumers.get(key, ()):
                if site.get('slot', '').upper() in {'NAME1', 'NAME2'}:
                    for resource in site.get('resources', ()):
                        path = Path(resource)
                        if path.suffix.casefold() == '.cre':
                            self.names[path.stem.casefold()].add(entry.variants[0].text)
        self.responses = {}
        self.starts = defaultdict(list)
        self.writes = defaultdict(list)
        self.unknown_writes = set()
        start_sites = []
        changed_dialogues = set()
        for source in sorted(usage.source_fallbacks):
            script = source_label(source)
            suffix = source.suffix.casefold()
            owner = actors.owner(source)
            if suffix == '.d':
                for _, actions in usage.embedded_actions(source):
                    for call, actor in script_actions(actions, owner, actors):
                        self.record_write(call, f'{script}:{call.line} (D action)', '')
                        if call.name.upper() in DIALOGUE_CHANGES:
                            changed_dialogues.update(actor.name.casefold().split(';'))
                continue
            if suffix != '.baf':
                continue
            responses = list(baf_responses(usage.tokens(source), structured=True))
            self.responses[source] = responses
            for block, response, _, condition, actions in responses:
                triggers = list(calls(condition))
                guards = required_globals(triggers)
                when = self.conditions(condition, triggers)
                for call, actor in script_actions(actions, owner, actors):
                    action = call.name.upper()
                    site = f'{script}:{call.line} (block {block}, response {response})'
                    self.record_write(call, site, when)
                    if action in DIALOGUE_CHANGES:
                        changed_dialogues.update(actor.name.casefold().split(';'))
                    if action in ASSIGNED_START | NAMED_START:
                        start_sites.append((call, actor, site, guards, when))
        for call, actor, site, guards, when in start_sites:
            action = call.name.upper()
            if action in NAMED_START and len(call.args) >= 2:
                dialogue = literal(call.args[0]).casefold()
                target = call.args[1]
            elif action in ASSIGNED_START and len(call.args) == 1:
                resources = actors.dialogues.get(actor, ())
                if len(resources) != 1 or actor.name.casefold() in changed_dialogues:
                    continue
                dialogue, = resources
                target = call.args[0]
            else:
                continue
            if not LITERAL_ID.fullmatch(dialogue):
                continue
            listener = actors.target(target, actor)
            description = (f'{site}: {call.name}({render(target)}); '
                           f'actor: {actor.name}{gender_label(actor)}; '
                           f'dialogue target: {listener.name}{gender_label(listener)}')
            self.starts[dialogue].append((guards, '; '.join(filter(None, (description, when)))))

    def record_write(self, call, site, condition):
        action = call.name.upper()
        if action not in GLOBAL_WRITES:
            return
        name, value = global_key(call)
        if not name:
            return
        if action == 'SETGLOBAL' and value is not None:
            self.writes[(name, value)].append((site, condition))
        else:
            self.unknown_writes.add(name)

    def conditions(self, tokens, triggers):
        facts = []
        for call in triggers:
            operation = call.name.upper()
            position = OBJECT_CONDITIONS.get(operation, len(call.args))
            if position >= len(call.args):
                continue
            identifier = literal(call.args[position]).casefold()
            if not identifier:
                continue
            # A quoted object name is a scripting name. Its spelling can
            # differ from the creature's resource filename.
            resources = self.actors.death_resources.get(identifier, ())
            actors = self.actors.by_name.get(identifier, ())
            if len(resources) != 1 or len(actors) != 1:
                continue
            actor, = actors
            names = self.names.get(next(iter(resources)), ())
            name = f' = {next(iter(names))}' if len(names) == 1 else ''
            gender = gender_label(actor)
            if name or gender:
                facts.append(actor.name + name + gender)
        context = f'conditions: {render(tokens)}' if tokens else ''
        if facts:
            context += '; condition creatures: ' + ', '.join(dict.fromkeys(facts))
        return context

    def dialogue_notes(self, dialogue, states):
        """Attach branch-specific evidence to a line's own state or reply."""
        entries = [state for state in states if state.condition.strip()]
        for state in states:
            tokens = tokenize(state.condition)
            triggers = list(calls(tokens))
            guards = required_globals(triggers)
            notes = []
            if tokens:
                notes.append('D entry ' + self.conditions(tokens, triggers))
            for flag in sorted(guards):
                writers = self.writes.get(flag, ())
                # A zero-valued flag may never have been initialized.
                if flag[1] == 0 or flag[0] in self.unknown_writes or len(writers) != 1:
                    continue
                site, condition = writers[0]
                if condition:
                    notes.append(f'Observed assignment of GLOBAL {flag[0]}={flag[1]} at {site}; {condition}')
            for start_guards, description in self.starts.get(dialogue, ()):
                conflicts = any(name == other and value != assigned
                                for name, value in guards for other, assigned in start_guards)
                if not conflicts and (guards & start_guards or entries == [state]):
                    notes.append('Possible scripted entry: ' + description)
            for line in state.lines:
                context = list(notes)
                if line.condition.strip():
                    local = tokenize(line.condition)
                    context.append('D line ' + self.conditions(local, calls(local)))
                if context:
                    yield line.line_id, '; '.join(dict.fromkeys(context))
