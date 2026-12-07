#!/bin/sh
# Apply dotagents to every agent on this machine. Safe to re-run.
#   ./install.sh           links instructions, registers hooks, installs skills
#   ./install.sh --no-skills   skip the slow npx step
set -eu
KIT=$(cd "$(dirname "$0")" && pwd)

# 1. Global instructions: one AGENTS.md, linked under each agent's file name.
link() { # <target file>; only for agents installed here
  [ -d "$(dirname "$1")" ] || return 0
  [ "$(readlink "$1" 2>/dev/null)" = "$KIT/AGENTS.md" ] && return 0
  [ -e "$1" ] && mv "$1" "$1.before-dotagents"
  ln -s "$KIT/AGENTS.md" "$1"
}
link "$HOME/.claude/CLAUDE.md"
link "$HOME/.codex/AGENTS.md"
link "$HOME/.gemini/GEMINI.md"
link "$HOME/.config/opencode/AGENTS.md"

# 2. Hooks: replace our own entries (any command naming .dotagents), keep everyone else's.
merge() { # <agent settings file> <kit hooks file>
  [ -d "$(dirname "$1")" ] || return 0
  [ -s "$1" ] || echo '{}' > "$1"
  cp "$1" "$1.bak-dotagents"
  jq --slurpfile kit "$2" '
    (. + ($kit[0] | del(.hooks))) as $s
    | $s | .hooks = reduce ($kit[0].hooks | to_entries[]) as $e (($s.hooks // {});
        .[$e.key] = ([(.[$e.key] // [])[] | select(tostring | contains(".dotagents") | not)] + $e.value))
  ' "$1.bak-dotagents" > "$1"
}
merge "$HOME/.claude/settings.json" "$KIT/hooks/hooks.json"
merge "$HOME/.codex/hooks.json" "$KIT/hooks/hooks.json"
merge "$HOME/.cursor/hooks.json" "$KIT/hooks/cursor.json"

# 3. Skills: npx skills installs each one and links it into every agent's skills folder.
[ "${1:-}" = "--no-skills" ] && exit 0
grep -v '^#' "$KIT/skills.txt" | while read -r src names; do
  [ -n "$src" ] || continue
  set -f; args=""; for n in $names; do args="$args --skill $n"; done
  # shellcheck disable=SC2086
  npx -y skills add "$src" -g -y $args </dev/null || echo "dotagents: failed to install $src" >&2
  set +f
done
