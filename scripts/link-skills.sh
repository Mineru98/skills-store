#!/bin/sh
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd -P)
for flavor in claude codex gemini; do
  case "$flavor" in
    gemini) dest="$HOME/.gemini/config/skills" ;;
    *) dest="$HOME/.$flavor/skills" ;;
  esac
  mkdir -p "$dest"
  for skill in "$root/.$flavor/skills/"*; do
    [ -f "$skill/SKILL.md" ] || continue
    target="$dest/$(basename "$skill")"
    if [ -L "$target" ]; then
      existing=$(readlink "$target")
      if [ "$existing" = "$skill" ]; then continue; fi
      printf '충돌: %s -> %s\n' "$target" "$existing" >&2
      exit 1
    elif [ -e "$target" ]; then
      printf '충돌: %s\n' "$target" >&2
      exit 1
    fi
    ln -s "$skill" "$target"
    printf '연결: %s -> %s\n' "$target" "$skill"
  done
done
old="$HOME/.codex/skills/skills"
if [ -L "$old" ] && [ "$(readlink "$old")" = "$root/.codex/skills/skills" ]; then
  rm "$old"
  printf '삭제: %s\n' "$old"
fi

for name in audit commit kill-process; do
  old="$HOME/.claude/commands/$name.md"
  if [ -L "$old" ] && [ "$(readlink "$old")" = "$root/.claude/commands/$name.md" ]; then
    rm "$old"
    printf '삭제: %s\n' "$old"
  fi
done
