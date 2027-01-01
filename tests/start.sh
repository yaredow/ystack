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
  grep -q 'same chat' "$file"
  grep -q 'independent review' "$file"
  grep -q 'read-only reviewer' "$file"
  grep -qi 'rerun.*review' "$file"
  grep -q 'partial' "$file"
  if grep -qi 'stop for .*review' "$file"; then exit 1; fi
  grep -q 'explicitly authorized after required checks pass' "$file"
  if grep -qi 'codex' "$file"; then exit 1; fi
  grep -q 'required checks pass' "$file"
  grep -qi 'recheck.*tip.*target' "$file"
  grep -qi 'verify remote ancestry' "$file"
done
grep -q 'Builders never merge or push' docs/plans/demo.md
grep -q 'Implementation base.*Pending' docs/plans/demo.md
test -f app/AGENTS.md
test ! -e docs/PRODUCT.md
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
git switch -qc linked-plan
mv docs/plans/demo.md docs/plans/real.md
ln -s real.md docs/plans/demo.md
git add docs
git commit -qm linked
git switch -q planning/demo
reject M1 --base linked-plan
# Git normally overwrites ignored files that are tracked on the new base.
git switch -qc tracked-local
echo tracked > local
git add -f local
git commit -qm tracked
git switch -q planning/demo
echo /local >> .git/info/exclude
echo private > local
test -z "$(git status --porcelain)"
reject M1 --base tracked-local
test "$(cat local)" = private
test -z "$(git branch --list implementation/demo-m1)"
echo '!/local' >> .git/info/exclude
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
