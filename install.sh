#!/usr/bin/env bash
# Install the lamport-style skill as a personal Claude Code skill by
# symlinking it into ~/.claude/skills. Pass --copy to copy instead.
set -euo pipefail

src="$(cd "$(dirname "$0")" && pwd)/skills/lamport-style"
dest_dir="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
dest="$dest_dir/lamport-style"

mkdir -p "$dest_dir"
if [ -e "$dest" ] || [ -L "$dest" ]; then
  echo "error: $dest already exists; remove it first" >&2
  exit 1
fi

if [ "${1:-}" = "--copy" ]; then
  cp -r "$src" "$dest"
  echo "Copied skill to $dest"
else
  ln -s "$src" "$dest"
  echo "Linked $dest -> $src"
fi
