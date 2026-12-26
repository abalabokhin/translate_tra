"""Translate the 20261224-actor-names dialogues with Astra 6.3. Finished dialogues are skipped.

    python run_test.py [effort] [repeat ...]     defaults: medium, repeats 1 2 3
Output: astra_<effort>/1..3. The Sol 6.2 high baseline is ../20261224-actor-names/with/1..3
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
MODEL = 'gpt-6.3-astra'
JOBS = 6
failed = Event()


def translate(effort, repeat, source):
    target = HERE / f'astra_{effort}' / repeat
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
                 '--model', MODEL, '--effort', effort, '--method', 'both', '--resume'],
                cwd=TOOLS, env={**os.environ, 'PYTHONUTF8': '1'}, stdout=log, stderr=subprocess.STDOUT)
    done = (target / source.name).is_file()
    if not done:
        failed.set()
    print(f"repeat {repeat} {source.stem}: {'done' if done else 'FAILED, see its log'}", flush=True)
    return done


def run(effort, work):
    with ThreadPoolExecutor(JOBS) as pool:
        return all(list(pool.map(lambda item: translate(effort, *item), work)))


def main():
    effort = sys.argv[1] if len(sys.argv) > 1 else 'medium'
    sources = sorted((BASE / 'source').glob('*.csv'))
    if not run(effort, [(repeat, source) for repeat in sys.argv[2:] or '123' for source in sources]):
        return 'Not finished. See the logs before running again.'
    print('Finished. Next: compare.py make')


if __name__ == '__main__':
    sys.exit(main())
