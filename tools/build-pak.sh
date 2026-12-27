#!/bin/sh
# Builds "NX Compat.pak", and a zip of it, in build/.
#
# usage: tools/build-pak.sh [NextUI-YYYYMMDD-N-all.zip]
#
# The zip is optional. Two paks, RetroRead and WiliWili, need libcrypto.so.1.1, a library that NextUI ships and
# NX Redux doesn't. It isn't in this repository. Give the script a NextUI release and it copies the library from there.
set -eu
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VERSION="$(cat "$ROOT/pak/version.txt")"
OUT="$ROOT/build/NX Compat.pak"
ZIP="$ROOT/build/NX-Compat-$VERSION.zip"
NEXTUI="${1:-}"
FONT=BPreplayBold-unhinted

rm -rf "$OUT" "$ZIP"
mkdir -p "$OUT/bin" "$OUT/res" "$OUT/licences"
cp "$ROOT/pak/launch.sh" "$ROOT/pak/compat.sh" "$ROOT/pak/version.txt" "$OUT/"
cp "$ROOT/pak/bin/"*.sh "$OUT/bin/"
cp "$ROOT/LICENSE" "$OUT/"
cp "$ROOT/licences/OFL-BPreplay.txt" "$OUT/licences/"

# NextUI has this font under two names. Both copies get one extra line break at the end, which a font reader never
# looks at. It lets NX Compat tell its copy from the same font in a later NX Redux, and leave that one alone.
for name in "$FONT.otf" "${FONT}_b.otf"; do
	{ cat "$ROOT/pak/res/$FONT.otf"; echo; } > "$OUT/res/$name"
done

if [ -n "$NEXTUI" ]; then
	[ -f "$NEXTUI" ] || { echo "there is no file $NEXTUI" >&2; exit 1; }
	mkdir -p "$OUT/lib"
	TMP="$(mktemp -d)"
	trap 'rm -rf "$TMP"' EXIT
	unzip -p "$NEXTUI" MinUI.zip > "$TMP/MinUI.zip"
	unzip -p "$TMP/MinUI.zip" .system/tg5040/lib/libcrypto.so.1.1 > "$OUT/lib/libcrypto.so.1.1"
	[ -s "$OUT/lib/libcrypto.so.1.1" ] || { echo "libcrypto.so.1.1 isn't in $NEXTUI" >&2; exit 1; }
fi

chmod +x "$OUT/launch.sh" "$OUT/compat.sh" "$OUT/bin/"*.sh
(cd "$ROOT/build" && zip -qrX "$ZIP" "NX Compat.pak")
echo "built $OUT"
echo "and   $ZIP"
