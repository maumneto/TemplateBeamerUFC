#!/usr/bin/env bash
# Shows the last version and the next one, based on the commits after the last tag:
#   "feat!: ..." or "BREAKING CHANGE: ..." -> major (2.0.0)
#   "feat: ..."                            -> minor (1.4.0)
#   any other message                      -> patch (1.3.6)
set -euo pipefail

last=$(git for-each-ref --count=1 --sort=-v:refname --format='%(refname:short)' 'refs/tags/v*.*.*')
subjects=$(git log --format=%s "$last..HEAD")
bodies=$(git log --format=%b "$last..HEAD")

if [[ -z $subjects ]]; then
  echo "No commits after $last, there is nothing to release" >&2
  exit 1
fi

IFS=. read -r major minor patch <<< "${last#v}"
if grep -qE '^[a-z]+(\(.+\))?!:' <<< "$subjects" || grep -q '^BREAKING CHANGE:' <<< "$bodies"; then
  next="v$((major + 1)).0.0"
elif grep -qE '^feat(\(.+\))?:' <<< "$subjects"; then
  next="v$major.$((minor + 1)).0"
else
  next="v$major.$minor.$((patch + 1))"
fi

echo "last=$last"
echo "next=$next"
