#!/usr/bin/env python3
"""Point Formula/praesidio.rb at a Praesidio release.

    update_formula.py <formula.rb> <version> <SHA256SUMS>

Rewrites the url and sha256 of every target in the formula from the
release's SHA256SUMS. Fails (and changes nothing) if the version looks
wrong, an archive is missing from SHA256SUMS, or a target isn't found
exactly once in the formula.
"""
import pathlib
import re
import sys

REPO = "Godatcode/praesidio-releases"
TARGETS = [
    "aarch64-apple-darwin",
    "x86_64-apple-darwin",
    "aarch64-unknown-linux-musl",
    "x86_64-unknown-linux-musl",
]


def main() -> None:
    formula_path, version, sums_path = sys.argv[1:4]
    if not re.fullmatch(r"\d+\.\d+\.\d+", version):
        sys.exit(f"refusing unexpected version {version!r}")

    sums = {}
    for line in pathlib.Path(sums_path).read_text().splitlines():
        parts = line.split()
        if len(parts) == 2 and re.fullmatch(r"[0-9a-fA-F]{64}", parts[0]):
            sums[parts[1].lstrip("*")] = parts[0].lower()

    text = pathlib.Path(formula_path).read_text()
    for target in TARGETS:
        archive = f"praesidio-{version}-{target}.tar.gz"
        if archive not in sums:
            sys.exit(f"{archive} is not in SHA256SUMS")
        pattern = re.compile(
            r'url "https://github\.com/' + re.escape(REPO) + r'/releases/download/[^"]*-'
            + re.escape(target) + r'\.tar\.gz"(\s+)sha256 "[0-9a-f]{64}"'
        )
        url = f"https://github.com/{REPO}/releases/download/v{version}/{archive}"
        text, count = pattern.subn(
            lambda m: f'url "{url}"{m.group(1)}sha256 "{sums[archive]}"', text
        )
        if count != 1:
            sys.exit(f"expected one url/sha256 pair for {target}, found {count}")

    pathlib.Path(formula_path).write_text(text)


if __name__ == "__main__":
    main()
