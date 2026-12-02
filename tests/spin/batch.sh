#!/bin/bash
# usage: batch.sh <tool> <arm> <outdir> <reps> "<probe ids>" [skilldir]
H=$(cd "$(dirname "$0")" && pwd)
for id in $5; do for r in $(seq 1 $4); do
  [ -s "$3/$id-$2-$r.changes" ] || [ -f "$3/$id-$2-$r.txt" ] && continue
  "$H/run.sh" "$1" "$2" "$id" "$r" "$3" "$6" &
done; done; wait; echo DONE
