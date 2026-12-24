"""Start or continue the live test. Finished dialogues are skipped, so it is safe to run again.

    python experiments/translate_verify/20261224-actor-names/run_test.py
Repeats run one after another, both variants side by side. Stops at a Codex usage limit.
"""
import os
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
TOOLS = HERE.parents[2]
VARIANTS = ('without', 'with')


def main():
    total = len(list((HERE / 'source').glob('*.csv')))
    for repeat in ('1', '2', '3'):
        jobs = []
        for variant in VARIANTS:
            log = HERE / variant / f'{repeat}.log'
            log.parent.mkdir(exist_ok=True)
            with log.open('w', encoding='utf-8') as handle:
                jobs.append((variant, log, subprocess.Popen(
                    [sys.executable, 'translate_dialogs.py', str(HERE / 'source'),
                     '--target', str(HERE / variant / repeat),
                     '--actors', str(HERE / 'actors' / f'{variant}_names.csv'), '--resume'],
                    cwd=TOOLS, env={**os.environ, 'PYTHONUTF8': '1'}, stdout=handle, stderr=subprocess.STDOUT)))
        complete = True
        for variant, log, job in jobs:
            job.wait()
            done = len(list((HERE / variant / repeat).glob('*_dialogue_*.csv')))
            print(f'{variant} names, repeat {repeat}: {done} of {total}', flush=True)
            if done < total:
                complete = False
                print(''.join(line for line in log.read_text(encoding='utf-8').splitlines(True)
                              if 'Error' in line or 'Stopping' in line))
        if not complete:
            return 'Not finished. Run the same command again (after the usage limit resets, if that was the reason).'
    print('Finished. Next: compare.py make')


if __name__ == '__main__':
    sys.exit(main())
