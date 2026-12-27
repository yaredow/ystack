#!/bin/sh
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export HOME="$tmp/home"
cli="$root/bin/ystack"
skills="$HOME/.codex/skills"
bin="$HOME/.local/bin/ystack"

reject() {
  if "$@" >/dev/null 2>&1; then
    echo "Expected failure: $*" >&2
    exit 1
  fi
}

reject "$cli" install --targets codex,unknown
test ! -L "$bin"
reject "$cli" install --targets ','
mkdir -p "$skills"
ln -s "$tmp/foreign" "$skills/clean-code"
reject "$cli" install --targets codex
test "$(readlink "$skills/clean-code")" = "$tmp/foreign"
unlink "$skills/clean-code"

# An upgraded checkout can have old links to skills that became packs.
ln -s "$root/skills/scope" "$skills/scope"
"$cli" install --targets codex
"$bin" install --targets codex
test ! -L "$skills/scope"
test ! -L "$skills/find-skill"
"$bin" status | grep -q '4/4 linked'
"$bin" pack add scope
ln -s "$tmp/foreign" "$skills/find-skill"
"$bin" install --targets codex
test "$(readlink "$skills/find-skill")" = "$tmp/foreign"
test "$(readlink "$skills/scope")" = "$root/packs/scope"
"$bin" pack remove scope
test ! -L "$skills/scope"
ln -s "$tmp/foreign" "$skills/foreign"
"$bin" uninstall
test ! -L "$bin"
test ! -L "$skills/clean-code"
test -L "$skills/foreign"
test -L "$skills/find-skill"

cd "$tmp"
"$cli" init app
test "$(ls -A app)" = AGENTS.md
echo custom > app/AGENTS.md
"$cli" init app --product
test -s app/docs/PRODUCT.md
test "$(cat app/AGENTS.md)" = custom
mkdir outside
ln -s "$tmp/outside" app/docs/plans
cd app
reject "$cli" plan demo --force
reject "$cli" pkg ../outside
test -z "$(ls -A ../outside)"

# Exercise malformed local metadata without changing the checkout.
mkdir -p "$tmp/bin" "$tmp/skills/demo"
cp "$cli" "$tmp/bin/ystack"
printf '%s\n' '---' 'name: wrong' 'description: Example' '---' > "$tmp/skills/demo/SKILL.md"
reject "$tmp/bin/ystack" install
test ! -L "$bin"
