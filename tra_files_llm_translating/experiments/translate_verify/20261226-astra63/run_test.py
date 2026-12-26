"""Translate the 20261224-actor-names dialogues with Astra 6.3 or Opus 5.6. Finished dialogues are skipped.

    python run_test.py [medium|high|opus] [repeat ...]     defaults: medium, repeats 1 2 3
Output: astra_medium, astra_high or opus_high, each with 1..3. Opus runs at high effort through
claude_as_codex.py and the Claude subscription (set CLAUDE_BIN if `claude` is not on PATH).
The Sol 6.2 high baseline is ../20261224-actor-names/with/1..3
(same prompts, not rerun). Each dialogue is a separate process, at most JOBS at once;
no new ones start after a failure.
"""
from concurrent.futures import ThreadPoolExecutor
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
from threading import Event

HERE = Path(__file__).resolve().parent
TOOLS = HERE.parents[2]
BASE = HERE.parent / '20261224-actor-names'
VARIANTS = {
    'medium': ('astra_medium', 'gpt-6.3-astra', 'medium', 'codex'),
    'high': ('astra_high', 'gpt-6.3-astra', 'high', 'codex'),
    'opus': ('opus_high', 'claude-opus-5-6', 'high', str(HERE / 'claude_as_codex.py')),
}
JOBS = 6
failed = Event()


def translate(variant, repeat, source):
    name, model, effort, binary = VARIANTS[variant]
    target = HERE / name / repeat
    if (target / source.name).is_file():
        return True
    if failed.is_set():
        return False
    target.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix='astra-source-') as folder:
        shutil.copy(source, folder)
        with (target / f'{source.stem}.log').open('a', encoding='utf-8') as log:
            subprocess.run(
                [sys.executable, 'translate_dialogs.py', folder, '--target', str(target),
                 '--actors', str(BASE / 'actors' / 'with_names.csv'), '--backend', 'codex',
                 '--model', model, '--codex-bin', binary, '--effort', effort, '--method', 'both', '--resume'],
                cwd=TOOLS, env={**os.environ, 'PYTHONUTF8': '1', 'CLAUDE_EVENTS': str(target / '_claude'),
                               'CLAUDE_EVENTS_NAME': source.stem}, stdout=log, stderr=subprocess.STDOUT)
    done = (target / source.name).is_file()
    if not done:
        failed.set()
    print(f"repeat {repeat} {source.stem}: {'done' if done else 'FAILED, see its log'}", flush=True)
    return done


def run(variant, work):
    with ThreadPoolExecutor(JOBS) as pool:
        return all(list(pool.map(lambda item: translate(variant, *item), work)))


def main():
    variant = sys.argv[1] if len(sys.argv) > 1 else 'medium'
    sources = sorted((BASE / 'source').glob('*.csv'))
    if not run(variant, [(repeat, source) for repeat in sys.argv[2:] or '123' for source in sources]):
        return 'Not finished. See the logs before running again.'
    print('Finished. Next: compare.py make')


if __name__ == '__main__':
    sys.exit(main())
