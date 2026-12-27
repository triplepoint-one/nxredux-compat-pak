#!/bin/sh
# Fills a folder with a first set of paks for an NX Redux card.
#
#   tools/fetch-paks.sh [LIST]
#
# It reads lists/starter-set.tsv, or the list you give it. Every pak is downloaded from its author's release,
# compared with the checksum in the list and unpacked to where the console looks for it:
#
#   build/card/Tools/tg5040/<name>.pak
#   build/card/Emus/tg5040/<name>.pak
#
# NX Compat goes in too. Copy what is inside build/card onto the SD card and nothing already on it gets lost,
# except older copies of the same paks. Downloads stay in build/downloads, so a second run is quick.
# It stops at the first file that isn't the one in the list.
set -eu
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
LIST="${1:-$ROOT/lists/starter-set.tsv}"
CARD="$ROOT/build/card"
DOWNLOADS="$ROOT/build/downloads"
TAB="$(printf '\t')"

sum() {
	if command -v sha256sum >/dev/null 2>&1; then sha256sum "$1"; else shasum -a 256 "$1"; fi | cut -d' ' -f1
}

mkdir -p "$DOWNLOADS" "$CARD/Tools/tg5040" "$CARD/Emus/tg5040"
"$ROOT/tools/build-pak.sh" >/dev/null
rm -rf "$CARD/Tools/tg5040/NX Compat.pak"
cp -R "$ROOT/build/NX Compat.pak" "$CARD/Tools/tg5040/"
echo "ok  Tools/NX Compat.pak"

grep -v '^#' "$LIST" | while IFS="$TAB" read -r kind name version wants sha url games; do
	[ -n "$kind" ] || continue
	case "$kind" in
		tool) sub=Tools ;;
		emu)  sub=Emus ;;
		*)    echo "$name: a pak is a tool or an emu, not \"$kind\"" >&2; exit 1 ;;
	esac

	file="$DOWNLOADS/$(printf '%s-%s-%s' "$name" "$version" "$(basename "$url")" | tr ' /' '__')"
	if [ ! -f "$file" ]; then
		curl -fsSL --retry 2 --max-time 900 -o "$file.part" "$url" || { echo "$name: the download failed ($url)" >&2; exit 1; }
		mv "$file.part" "$file"
	fi
	if [ "$(sum "$file")" != "$sha" ]; then
		echo "$name: this isn't the file in the list. Its author may have replaced it. Look at $url before you change the checksum" >&2
		exit 1
	fi

	tmp="$(mktemp -d)"
	unzip -q -o "$file" -d "$tmp"
	if [ -f "$tmp/launch.sh" ]; then
		src="$tmp"                                                                      # the zip is the pak
	elif [ -d "$tmp/$sub/tg5040" ]; then
		src="$(find "$tmp/$sub/tg5040" -maxdepth 1 -type d -name '*.pak' | head -n 1)"  # the zip is laid out like a card
	else
		src="$(find "$tmp" -maxdepth 1 -type d -name '*.pak' | head -n 1)"              # the zip holds one pak folder
	fi
	if [ -z "$src" ] || [ ! -f "$src/launch.sh" ]; then
		echo "$name: there is no launch.sh in it" >&2
		rm -rf "$tmp"
		exit 1
	fi
	dest="$CARD/$sub/tg5040/$name.pak"
	rm -rf "$dest"
	cp -R "$src" "$dest"
	chmod -R u+rwX,go+rX "$dest"
	find "$dest" -name .DS_Store -delete
	rm -rf "$tmp"
	if [ "$wants" = "-" ]; then echo "ok  $sub/$name.pak"; else echo "ok  $sub/$name.pak (wants $wants)"; fi
	[ "$games" = "-" ] || echo "    its games go in Roms/$games"
done
echo
echo "Ready in $CARD"
