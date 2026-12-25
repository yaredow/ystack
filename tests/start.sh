#!/bin/sh
set -eu
cli=$(cd "$(dirname "$0")/.." && pwd)/bin/ystack
repo=$(mktemp -d)
trap 'rm -rf "$repo"' EXIT
cd "$repo"
git init -q -b main
git config user.email test@example.invalid
git config user.name Test
"$cli" init
mkdir app
"$cli" pkg app
git add .
git commit -qm baseline
git switch -qc planning/demo
"$cli" plan demo
grep -q 'implementation/demo-m1' docs/plans/demo.md
for file in AGENTS.md docs/plans/demo.md; do
  grep -q 'Never merge, push' "$file"
  grep -q 'Only Codex may merge and push' "$file"
done
git add .
git commit -qm plan
base=$(git rev-parse HEAD)
reject() {
  if "$cli" start demo "$@" >/dev/null 2>&1; then exit 1; fi
  test "$(git branch --show-current)" = planning/demo
}
reject M1 --base main
reject M1 --base missing
reject M0 --base HEAD
touch local
reject M1 --base HEAD
test -f local
mv local .git/local
"$cli" start demo M1 --base planning/demo
test "$(git branch --show-current)" = implementation/demo-m1
test "$(git rev-parse HEAD)" = "$base"
git switch -q planning/demo
reject M1 --base HEAD
git update-ref refs/remotes/origin/implementation/demo-m2 HEAD
reject M2 --base HEAD
