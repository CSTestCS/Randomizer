#!/usr/bin/env bash
# Compiles app.rc (icon + version info) into ../rsrc_windows_amd64.syso,
# which `go build` links into Randomizer.exe automatically.
set -euo pipefail
cd "$(dirname "$0")"
WINDRES="${WINDRES:-$(command -v llvm-windres || command -v llvm-windres-18 || command -v x86_64-w64-mingw32-windres)}"
"$WINDRES" --target=pe-x86-64 -I . -i app.rc -O coff -o ../rsrc_windows_amd64.syso
echo "Wrote rsrc_windows_amd64.syso"
