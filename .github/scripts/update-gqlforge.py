#!/usr/bin/env python3
"""Update Formula/gqlforge.rb from the latest gqlforge release.

Only the version, URLs and checksums of the existing formula are rewritten.
The released Ruby is compared as text and never executed or copied in.
"""

import hashlib
import json
import os
import re
import sys
import urllib.request

REPO = "smartcrabai/gqlforge"
DOWNLOAD = f"https://github.com/{REPO}/releases/download"
PAIR = re.compile(r'url "([^"]+)"\n(\s*)sha256 "([0-9a-f]{64})"')


def fetch(url, headers=None):
    request = urllib.request.Request(url, headers=headers or {})
    with urllib.request.urlopen(request, timeout=300) as response:
        return response.read()


def version_of(formula):
    found = re.findall(r'^\s*version "(\d+\.\d+\.\d+)"$', formula, re.M)
    if len(found) != 1:
        sys.exit("expected exactly one plain version line")
    return found[0]


def shape(formula, version):
    formula = formula.replace(f'version "{version}"', 'version "V"')
    formula = formula.replace(f"{DOWNLOAD}/v{version}/", f"{DOWNLOAD}/vV/")
    return re.sub(r'sha256 "[0-9a-f]{64}"', 'sha256 "S"', formula)


def checksums(formula, version):
    prefix = f"{DOWNLOAD}/v{version}/"
    pairs = PAIR.findall(formula)
    if not pairs or len(pairs) != len(re.findall(r"^\s*url ", formula, re.M)):
        sys.exit("every url must be followed by a sha256")
    result = {}
    for url, _, sha in pairs:
        name = url.removeprefix(prefix)
        if not url.startswith(prefix) or not re.fullmatch(r"[A-Za-z0-9_.-]+", name):
            sys.exit(f"unexpected download URL: {url!r}")
        result[name] = sha
    return result


def main(path):
    headers = {"Accept": "application/vnd.github+json"}
    if token := os.environ.get("GITHUB_TOKEN"):
        headers["Authorization"] = f"Bearer {token}"
    # "latest" never returns drafts or prereleases.
    release = json.loads(fetch(f"https://api.github.com/repos/{REPO}/releases/latest", headers))
    match = re.fullmatch(r"v(\d+\.\d+\.\d+)", release["tag_name"])
    if not match:
        sys.exit(f"unexpected tag: {release['tag_name']!r}")
    new = match[1]

    with open(path, encoding="utf-8") as file:
        formula = file.read()
    old = version_of(formula)
    if tuple(map(int, new.split("."))) <= tuple(map(int, old.split("."))):
        print(f"no change: formula {old}, latest release {new}")
        return

    released = fetch(f"{DOWNLOAD}/v{new}/gqlforge.rb").decode()
    previous = fetch(f"{DOWNLOAD}/v{old}/gqlforge.rb").decode()
    if version_of(released) != new:
        sys.exit("released formula version does not match the tag")
    if shape(released, new) != shape(previous, old):
        sys.exit("released formula changed beyond version, URLs and checksums; update it by hand")

    sums = checksums(released, new)
    if sums.keys() != checksums(formula, old).keys():
        sys.exit("release files differ from the current formula")
    for name, sha in sums.items():
        if hashlib.sha256(fetch(f"{DOWNLOAD}/v{new}/{name}")).hexdigest() != sha:
            sys.exit(f"checksum mismatch: {name}")

    updated = PAIR.sub(
        lambda m: f'url "{DOWNLOAD}/v{new}/{(name := m[1].rsplit("/", 1)[1])}"\n{m[2]}sha256 "{sums[name]}"',
        formula,
    ).replace(f'version "{old}"', f'version "{new}"')
    if shape(updated, new) != shape(formula, old):
        sys.exit("unexpected change to the formula")
    with open(path, "w", encoding="utf-8") as file:
        file.write(updated)
    print(f"updated: {old} -> {new}")


if __name__ == "__main__":
    main(sys.argv[1])
