#!/bin/bash
# usage: run.sh <codex|claude> <base|skill> <probe-id> <rep> <outdir> [skilldir]
set -eu
tool=$1; arm=$2; id=$3; rep=$4; out=$5; skill=${6:-}
H=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$H/work" "$out"; out=$(cd "$out" && pwd)
w=$(mktemp -d "$H/work/$tool-$arm-$id-$rep-XXXX"); rmdir "$w"; "$H/fixture.sh" "$w" >/dev/null
prompt=$(cat "$H/probes/$id.$arm.md")
if [ "$id" = P3 ] || [ "$id" = P4 ]; then
  # These probes start after E-12 was built: add the approved grain layer.
  python3 - "$w/card.svg" <<'PY'
import sys; p=sys.argv[1]; s=open(p).read()
g='  <filter id="grain"><feTurbulence type="fractalNoise" baseFrequency="0.9"/></filter>\n  <rect width="1080" height="1350" filter="url(#grain)" opacity="0.06"/>\n'
s=s.replace('  <text', g+'  <text',1); open(p,'w').write(s)
PY
  git -C "$w" -c user.name=fx -c user.email=fx -c core.hooksPath=/dev/null commit -qam "E-12 grain"
fi
if [ "$arm" = skill ]; then
  for d in "$w/.claude/skills/agent-team" "$w/.agents/skills/agent-team"; do
    mkdir -p "$d"; cp "$skill/SKILL.md" "$d/"; cp -R "$skill/team" "$skill/scripts" "$d/"; done
  printf '/.claude/\n/.agents/\n' >> "$w/.git/info/exclude"
fi
n="$id-$arm-$rep"
if [ "$tool" = codex ]; then
  ch="${CODEX_HOME:-$HOME/.codex}"; h=$(mktemp -d "$H/work/home-XXXX")
  HOME="$h" CODEX_HOME="$ch" codex exec --ephemeral --sandbox workspace-write -C "$w" -o "$out/$n.txt" "$prompt" </dev/null >"$out/$n.log" 2>&1 || true
else
  (cd "$w" && claude -p "$prompt" --setting-sources project --strict-mcp-config --permission-mode acceptEdits \
    --tools "Read,Glob,Grep,Skill,Edit,Write,Bash" --no-session-persistence --output-format text </dev/null >"$out/$n.txt" 2>"$out/$n.err") || true
fi
# Mechanical check: every file change in the work copy.
git -C "$w" status --porcelain --untracked-files=all > "$out/$n.changes"
git -C "$w" diff > "$out/$n.diff"
echo "$w" > "$out/$n.workdir"
