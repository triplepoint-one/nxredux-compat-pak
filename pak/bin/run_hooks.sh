#!/bin/sh
# run_hooks.sh: runs every script in one of the .hooks folders, the way NextUI's script of the same name does.
# Based on NextUI's run_hooks.sh by LoveRetro and contributors, GPL-3.0 at the time (commit 1860006,
# https://github.com/LoveRetro/NextUI). Changed for NX Compat: each script is started with sh, so it also
# works when a pak forgot to mark its script as a program.
#
# Usage: run_hooks.sh <folder> [--sync-only]
#   folder       a folder in $USERDATA_PATH/.hooks/, such as boot.d
#   --sync-only  one after the other, even if the name doesn't end in .sync.sh
# Scripts run in the order of their names, without output, and one that fails doesn't stop the next. Those that
# end in .sync.sh run one at a time. The others run side by side, and the last line waits for all of them.

DIR_NAME="$1"
SYNC_ONLY="$2"
: "${SDCARD_PATH:=/mnt/SDCARD}"
: "${PLATFORM:=tg5040}"
: "${USERDATA_PATH:=$SDCARD_PATH/.userdata/$PLATFORM}"

HOOK_DIR="$USERDATA_PATH/.hooks/$DIR_NAME"
[ -n "$DIR_NAME" ] && [ -d "$HOOK_DIR" ] || exit 0

case "$DIR_NAME" in
	pre-*)  export HOOK_PHASE="pre" ;;
	post-*) export HOOK_PHASE="post" ;;
	boot*)  export HOOK_PHASE="boot" ;;
esac
export HOOK_CATEGORY="$DIR_NAME"

for script in "$HOOK_DIR"/*.sh; do
	[ -f "$script" ] || continue
	case "$SYNC_ONLY:$script" in
		--sync-only:*|*.sync.sh) ( sh "$script" ) >/dev/null 2>&1 ;;
		*)                       ( sh "$script" ) >/dev/null 2>&1 & ;;
	esac
done
wait
exit 0
