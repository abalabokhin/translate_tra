"""Structural parsing for BAF response blocks and script calls."""

from dataclasses import dataclass
import json
import re


def render(tokens):
    return ' '.join(json.dumps(t.value, ensure_ascii=False) if t.kind == 'string' else t.value
                    for t in tokens)


def word(token, value):
    return token.kind == 'word' and token.value.upper() == value


@dataclass
class Call:
    name: str
    args: list
    line: int
    negated: bool = False


def calls(tokens):
    """Top-level action calls; nested object selectors remain argument tokens."""
    i = 0
    while i < len(tokens):
        if tokens[i].kind != 'word' or i + 1 == len(tokens) or tokens[i + 1].value != '(':
            i += 1
            continue
        start, depth, square, args = i + 2, 1, 0, []
        j = start
        while j < len(tokens):
            token = tokens[j]
            if token.kind == 'word':
                depth += (token.value == '(') - (token.value == ')')
                square += (token.value == '[') - (token.value == ']')
                if token.value == ',' and depth == 1 and square == 0:
                    args.append(tokens[start:j])
                    start = j + 1
                if depth == 0:
                    if start < j:
                        args.append(tokens[start:j])
                    break
            j += 1
        if depth:
            raise ValueError(f'Unclosed BAF action {tokens[i].value} at line {tokens[i].line}')
        yield Call(tokens[i].value, args, tokens[i].line, i > 0 and word(tokens[i-1], '!'))
        i = j + 1


def baf_responses(tokens, *, structured=False):
    """Keep alternative RESPONSE branches separate; never invent a dialogue edge."""
    i, block = 0, 0
    while i < len(tokens):
        if not word(tokens[i], 'IF'):
            raise ValueError(f'Expected BAF IF at line {tokens[i].line}: {tokens[i].value!r}')
        block += 1
        start = i + 1
        depth = 0
        while i + 1 < len(tokens):
            i += 1
            t = tokens[i]
            if t.kind == 'word':
                depth += (t.value == '(') - (t.value == ')')
            if depth == 0 and word(t, 'THEN'):
                break
        else:
            raise ValueError(f'BAF block {block}: missing THEN')
        condition = tokens[start:i] if structured else render(tokens[start:i])
        i += 1
        response = 0
        while i < len(tokens) and not word(tokens[i], 'END'):
            if not word(tokens[i], 'RESPONSE'):
                raise ValueError(f'BAF block {block}: expected RESPONSE at line {tokens[i].line}')
            response += 1
            i += 1
            # Weight is a native number, not a TRA/TLK reference.
            if i >= len(tokens) or not re.fullmatch(r'#?\d+', tokens[i].value):
                raise ValueError(f'BAF block {block}: invalid RESPONSE weight')
            weight = tokens[i].value
            i += 1
            start, depth = i, 0
            while i < len(tokens):
                t = tokens[i]
                if depth == 0 and (word(t, 'RESPONSE') or word(t, 'END')):
                    break
                if t.kind == 'word':
                    depth += (t.value == '(') - (t.value == ')')
                i += 1
            yield block, response, weight, condition, tokens[start:i]
        if i >= len(tokens):
            raise ValueError(f'BAF block {block}: missing END')
        i += 1


