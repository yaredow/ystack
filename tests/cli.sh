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

# Other installers copy skills into the shared directory or link to those copies.
(
  export HOME="$tmp/external"
  shared="$HOME/.agents/skills"
  mkdir -p "$shared"
  cp -R "$root/skills/clean-code" "$root/packs/scope" "$shared/"
  ln -s "$root/skills/milestone" "$shared/milestone"
  ln -s "$tmp/missing" "$shared/qa-verify"
  "$cli" status > "$tmp/status"
  grep -q 'core:  1/.* linked' "$tmp/status"
  grep -q 'unmanaged: clean-code, scope$' "$tmp/status"
  grep -q 'missing: .*qa-verify' "$tmp/status"
  if grep -q 'missing: .*clean-code' "$tmp/status"; then exit 1; fi
  "$cli" uninstall
  test -f "$shared/clean-code/SKILL.md"
  test -f "$shared/scope/SKILL.md"
  test ! -L "$shared/milestone"
)

rules="$HOME/.codex/AGENTS.md"
mkdir -p "$skills"
ln -s "$tmp/foreign" "$skills/clean-code"
reject "$cli" install --targets codex --routing
test ! -e "$rules"
test "$(readlink "$skills/clean-code")" = "$tmp/foreign"
unlink "$skills/clean-code"

# An upgraded checkout can have old links to skills that became packs.
ln -s "$root/skills/scope" "$skills/scope"
ln -s "$root/skills/find-skill" "$skills/find-skill"
"$bin" status > "$tmp/before"
grep -q 'obsolete.*scope' "$tmp/before"
grep -q 'obsolete.*find-skill' "$tmp/before"
grep -q 'install --targets codex' "$tmp/before"
"$cli" install --targets codex
"$bin" install --targets codex
test ! -L "$skills/scope"
test ! -L "$skills/find-skill"
set -- "$root"/skills/*/SKILL.md
"$bin" status > "$tmp/after"
grep -q "core:  $#/$# linked" "$tmp/after"
if grep -q obsolete "$tmp/after"; then exit 1; fi
"$bin" install --targets codex,claude
"$bin" uninstall --targets claude --keep-bin
test ! -L "$HOME/.claude/skills/clean-code"
test -L "$skills/clean-code"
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

# Global routing is opt-in and reversible, including a missing final newline.
printf 'Personal rules\r\nKeep this' > "$tmp/original"
cp "$tmp/original" "$rules"
chmod 600 "$rules"
"$cli" install --targets codex
cmp "$tmp/original" "$rules"
"$cli" install --routing --targets codex,claude,gemini,agents,cursor
test -s "$HOME/.claude/CLAUDE.md"
test -s "$HOME/.gemini/GEMINI.md"
test ! -e "$HOME/.agents/AGENTS.md"
test ! -e "$HOME/.cursor/AGENTS.md"
for name in clean-code qa-verify audit-plan milestone; do grep -q "$name" "$rules"; done
cp "$rules" "$tmp/installed"
sed 's/Use clean-code/Use previous-version/' "$tmp/installed" > "$rules"
"$cli" install --targets codex
grep -q 'previous-version' "$rules"
"$cli" install --routing --targets codex
"$cli" install --routing --targets codex
cmp "$tmp/installed" "$rules"
test "$(stat -c %a "$rules" 2>/dev/null || stat -f %Lp "$rules")" = 600
"$cli" status | grep -q 'routing: enabled'
"$cli" uninstall --targets codex --keep-bin
cmp "$tmp/original" "$rules"
"$cli" install --routing --targets codex
printf 'Afterwards\n' >> "$rules"
"$cli" uninstall --targets codex --keep-bin
printf '\nAfterwards\n' >> "$tmp/original"
cmp "$tmp/original" "$rules"
test -s "$HOME/.claude/CLAUDE.md"
"$cli" uninstall
test ! -e "$HOME/.claude/CLAUDE.md"
test ! -e "$HOME/.gemini/GEMINI.md"
mv "$rules" "$tmp/user-rules"
ln -s "$tmp/user-rules" "$rules"
reject "$cli" install --routing --targets codex
cmp "$tmp/original" "$tmp/user-rules"
unlink "$rules"
cat "$tmp/installed" "$tmp/installed" > "$rules"
reject "$cli" install --routing --targets codex
sed '$d' "$tmp/installed" > "$rules"
reject "$cli" install --routing --targets codex
reject "$cli" uninstall --targets codex
test -L "$skills/clean-code"
cp "$tmp/original" "$rules"
"$cli" uninstall

cd "$tmp"
"$cli" init app
test "$(ls -A app)" = AGENTS.md
echo custom > app/AGENTS.md
"$cli" init app --product
test -s app/docs/PRODUCT.md
test "$(cat app/AGENTS.md)" = custom
mkdir blocked
echo custom > blocked/AGENTS.md
echo occupied > blocked/docs
reject "$cli" init blocked --product --force
test "$(cat blocked/AGENTS.md)" = custom
test "$(cat blocked/docs)" = occupied
mkdir -p restricted/docs
echo custom > restricted/AGENTS.md
chmod 600 restricted/docs
if [ ! -x restricted/docs ]; then
  reject "$cli" init restricted --product --force
  test "$(cat restricted/AGENTS.md)" = custom
fi
chmod 700 restricted/docs
ln -s missing app/docs/DESIGN.md
reject "$cli" init app --design --force
test "$(cat app/AGENTS.md)" = custom
unlink app/docs/DESIGN.md
ln -s missing app/GEMINI.md
reject "$cli" init app --design --claude --gemini --force
test "$(cat app/AGENTS.md)" = custom
test ! -e app/docs/DESIGN.md
test ! -e app/CLAUDE.md
unlink app/GEMINI.md
echo original > app/docs/DESIGN.md
chmod a-w app/docs/DESIGN.md
if [ ! -w app/docs/DESIGN.md ]; then
  reject "$cli" init app --design --force
  test "$(cat app/AGENTS.md)" = custom
fi
unlink app/docs/DESIGN.md
mkdir app/docs/DESIGN.md
reject "$cli" init app --design --force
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

mkdir "$tmp/templates"
cp "$root/templates/AGENTS.md" "$tmp/templates/"
reject "$tmp/bin/ystack" init . --product --force
test "$(cat AGENTS.md)" = custom

metadata="$tmp/skills/demo/SKILL.md"
for value in '' '""' '|' '>-' '|+' '>' '["list"]'; do
  printf '%s\n' --- 'name: demo' "description: $value" --- > "$metadata"
  reject "$tmp/bin/ystack" list
done
printf '%s\n' --- 'name: demo' 'description: One' 'description: Two' --- > "$metadata"
reject "$tmp/bin/ystack" list
printf '%s\n' --- 'name: demo' 'description: One' '  continuation' --- > "$metadata"
reject "$tmp/bin/ystack" list
printf '%s\n' --- 'name: "demo"' "description: 'Example: quoted'" --- > "$metadata"
"$tmp/bin/ystack" list | grep -q 'demo  *Example: quoted$'
