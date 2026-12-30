#!/usr/bin/env bash
# Checks next-version.sh in a temporary repository.
set -euo pipefail

script=$(realpath "$(dirname "$0")/next-version.sh")
repo=$(mktemp -d)
trap 'rm -rf "$repo"' EXIT
cd "$repo"
git init -q
commit() { git -c user.name=test -c user.email=test@localhost -c commit.gpgsign=false commit -q --allow-empty -m "$1"; }
check() {
  result=$(bash "$script" | sed -n 's/^next=//p')
  [[ $result == "$1" ]] || { echo "expected $1, got $result" >&2; exit 1; }
}

commit "first"
git tag v1.3; git tag v1.3.9; git tag v1.3.10 # v1.3 is ignored and 10 > 9
if bash "$script" 2> /dev/null; then echo "released without new commits" >&2; exit 1; fi
commit "adjust text";                         check v1.3.11
commit "fix: feat: is not at the start";      check v1.3.11
commit "feat(aula): new block";               check v1.4.0
commit "docs: text";                          check v1.4.0
git tag v1.4.0
commit "refactor!: rename command";           check v2.0.0
git tag v2.0.0
commit $'fix: option\n\nBREAKING CHANGE: x';  check v3.0.0
echo "next-version.sh: ok"
