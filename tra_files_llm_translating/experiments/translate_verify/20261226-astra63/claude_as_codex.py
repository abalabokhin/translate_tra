#!/usr/bin/env python3
"""Stand-in for the `codex` binary that sends the same prompt to Claude Code (subscription login).

translate_dialogs.py calls it through --codex-bin, so prompts, schema, validation and export are the
production ones. One request, no tools, settings, memory or MCP. The raw Claude events, with token
counts and limit percentages, are saved in the folder named by CLAUDE_EVENTS.
"""
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys

args = sys.argv[1:]
after = lambda name: args[args.index(name) + 1]
effort = after('-c').split('=', 1)[1].strip('"')
schema = json.loads(Path(after('--output-schema')).read_text(encoding='utf-8'))
binary = os.environ.get('CLAUDE_BIN') or shutil.which('claude')
env = {k: v for k, v in os.environ.items() if not k.startswith('CLAUDE')}
done = subprocess.run(
    [binary, '-p', '--model', after('--model'), '--effort', effort, '--safe-mode', '--setting-sources', '',
     '--strict-mcp-config', '--tools', '', '--disable-slash-commands', '--no-session-persistence',
     '--system-prompt', 'Follow the instructions in the user message.',
     '--json-schema', json.dumps(schema), '--output-format', 'stream-json', '--verbose'],
    input=sys.stdin.buffer.read(), stdout=subprocess.PIPE, env=env)
folder = Path(os.environ['CLAUDE_EVENTS'])
folder.mkdir(parents=True, exist_ok=True)
(folder / f"{os.environ['CLAUDE_EVENTS_NAME']}.jsonl").write_bytes(done.stdout)
events = [json.loads(line) for line in done.stdout.decode('utf-8').splitlines() if line.strip()]
result = next((e for e in reversed(events) if e.get('type') == 'result'), {})
answer = result.get('structured_output')
if done.returncode or result.get('is_error') or not answer:
    print(json.dumps({'type': 'error', 'message': str(result.get('result') or result.get('subtype') or 'no result')}))
    sys.exit(1)
Path(after('--output-last-message')).write_text(json.dumps(answer, ensure_ascii=False), encoding='utf-8')
u = result['usage']
cached = u.get('cache_read_input_tokens', 0)
print(json.dumps({'type': 'item.completed', 'item': {'type': 'agent_message'}}))
print(json.dumps({'type': 'turn.completed', 'usage': {
    'input_tokens': u['input_tokens'] + u.get('cache_creation_input_tokens', 0) + cached,
    'cached_input_tokens': cached, 'cache_write_input_tokens': u.get('cache_creation_input_tokens', 0),
    'output_tokens': u['output_tokens'],
    'reasoning_output_tokens': (u.get('output_tokens_details') or {}).get('thinking_tokens', 0)}}))
