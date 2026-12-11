#!/bin/sh
# Build one project in the Linux sandbox on the laptop and leave the log beside it.
# Usage: sh local_build.sh <project-folder-name>     (run from the sandbox shell)
# The project is copied out of the connected folder first, so no build files
# are written into Documents\GitHub. Only build.log is written back.
set -u
P="$1"
SRC="$HOME/mnt/GitHub/$P"
export PATH="$HOME/lean4/lean-4.36.0-linux/bin:$PATH"
rm -rf "$HOME/build/$P" && mkdir -p "$HOME/build/$P"
(cd "$SRC" && tar --exclude=.lake --exclude=viewer --exclude='*.pdf' --exclude=build.log -cf - .) | tar -xf - -C "$HOME/build/$P"
cd "$HOME/build/$P" && { lean --version; lake build; echo "lake exit code: $?"; } > "$SRC/build.log" 2>&1
tail -3 "$SRC/build.log"
