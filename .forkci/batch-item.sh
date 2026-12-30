#!/usr/bin/env bash
# batch-item.sh <item> : runs in the job. Applies the patch of the item to new/ and puts its programs and settings where forkci.sh looks for them.
cd new || exit 1; b=.forkci/batch/$1
if [ -f "$b/patch" ]; then git apply --whitespace=nowarn "$b/patch" || exit 1; fi
mv "$b/config" "$b/files" .forkci/ || exit 1
for f in probes extra.sh; do if [ -e "$b/$f" ]; then mv "$b/$f" .forkci/ || exit 1; fi; done
mv .forkci/batch ../other-items; git status --short | head -30
