#!/usr/bin/env sh
# Install the guided-workflow skills for Claude Code.
#
#   ./install.sh            # user-level: ~/.claude/skills (every repo)
#   ./install.sh <repo>     # project-level: <repo>/.claude/skills
#
# Re-running updates the skills in place. Only gw-* folders are touched.
set -eu

src="$(cd "$(dirname "$0")" && pwd)/skills"

if [ $# -ge 1 ]; then
  dest="$(cd "$1" && pwd)/.claude/skills"
else
  dest="${HOME}/.claude/skills"
fi

mkdir -p "$dest"
for skill in "$src"/gw-*; do
  name="$(basename "$skill")"
  rm -rf "${dest:?}/$name"
  cp -R "$skill" "$dest/$name"
  echo "installed $name -> $dest/$name"
done

echo
echo "Restart Claude Code (or start a new session), then run /gw-spec <task-slug> in your repo."
