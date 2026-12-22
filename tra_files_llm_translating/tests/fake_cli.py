"""Executable stand-in for the Codex CLI that also launches on Windows."""
import os
import sys


def make_fake_cli(path, source):
    """Return (launcher, script); rewriting the script changes later runs."""
    path.write_text(source, encoding='utf-8')
    path.chmod(0o755)
    if os.name != 'nt':
        return path, path
    # Windows cannot execute a shebang script directly.
    launcher = path.with_suffix('.cmd')
    launcher.write_text(f'@"{sys.executable}" -X utf8 "{path}" %*\n', encoding='utf-8')
    return launcher, path
