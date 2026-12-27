#!/bin/sh
# NX Compat: lets community paks made for NextUI find their files on NX Redux, without changing NX Redux.
#
#   compat.sh boot     apply, then run the paks' boot.d scripts (auto.sh calls this when the console starts)
#   compat.sh on       apply now, and register in auto.sh so that it applies again at every start
#   compat.sh off      undo all of it and unregister from auto.sh
#   compat.sh status   say what is in place
#
# What "apply" does. Doing it twice changes nothing, and no file of NX Redux's is overwritten:
#   1. NextUI keeps its system files in .system/<platform>/{bin,lib,paks,...}. NX Redux keeps them one step
#      higher, in .system/{bin,lib,paks,...}. Community paks have the NextUI address written into them, so each
#      NX Redux folder is mounted a second time, read-only, at the NextUI address. The card's file system has no
#      symbolic links, and mounts are gone after a restart, which is why this runs at every start.
#   2. Copies in the few files NextUI ships and NX Redux doesn't: two helper scripts, the BPreplay font and,
#      if this build has it, libcrypto 1.1. Only where nothing is there yet. Each copy is noted with its
#      checksum, so that "off" removes exactly those.
#   3. "boot" also runs $USERDATA_PATH/.hooks/boot.d/*.sh, the way NextUI does.
#
# An NX Redux update deletes .system/bin, lib and paks before it unpacks. The copies go with them and come back
# at the next start. If the update brings a file of the same name, that one is NX Redux's from then on: the
# checksum no longer matches, and "off" leaves it alone.
#
# Every "on" and every "boot" leaves the report of "status" on the card, in $STATE_DIR/status.txt. The log is only
# for looking for faults: NX Redux keeps logs in memory, unless Debug logging is on in its Developer settings.

PAK_DIR="$(cd "$(dirname "$0")" && pwd)"
: "${SDCARD_PATH:=/mnt/SDCARD}"
: "${PLATFORM:=tg5040}"
: "${USERDATA_PATH:=$SDCARD_PATH/.userdata/$PLATFORM}"
SYS="$SDCARD_PATH/.system"
NEXTUI_SYS="$SYS/$PLATFORM"
STATE_DIR="$USERDATA_PATH/nx-compat"
MANIFEST="$STATE_DIR/copied.txt"
REPORT="$STATE_DIR/status.txt"
LOG="${LOGS_PATH:-$USERDATA_PATH/logs}/nx-compat.txt"
AUTO="$USERDATA_PATH/auto.sh"
PROC_MOUNTS="${NXC_PROC_MOUNTS:-/proc/mounts}"   # tests point this at a fake file
TAB="$(printf '\t')"
MARK_BEGIN="# >>> NX Compat (managed by NX Compat.pak, do not edit) >>>"
MARK_END="# <<< NX Compat <<<"

# NX Redux folders to show at the NextUI address
BIND_DIRS="bin lib cores paks shaders etc res"
# files NextUI ships and NX Redux doesn't: <where it is in this pak>:<where it goes under .system>
EXTRA_FILES="bin/run_hooks.sh:bin/run_hooks.sh bin/governor.sh:bin/governor.sh res/BPreplayBold-unhinted.otf:res/BPreplayBold-unhinted.otf res/BPreplayBold-unhinted_b.otf:res/BPreplayBold-unhinted_b.otf lib/libcrypto.so.1.1:lib/libcrypto.so.1.1"

mkdir -p "$(dirname "$LOG")" 2>/dev/null

log() {
	echo "$(date '+%Y-%m-%d %H:%M:%S') $*" >> "$LOG"
}

is_nx_redux() {
	head -n 1 "$SYS/version.txt" 2>/dev/null | grep -q '^NXRedux'
}

is_mounted() {
	awk -v t="$1" '$2 == t { found = 1 } END { exit !found }' "$PROC_MOUNTS" 2>/dev/null
}

bind_dirs() {
	for d in $BIND_DIRS; do
		src="$SYS/$d"
		dst="$NEXTUI_SYS/$d"
		[ -d "$src" ] || continue
		is_mounted "$dst" && continue
		mkdir -p "$dst" || { log "cannot create $dst"; continue; }
		if mount --bind "$src" "$dst" 2>>"$LOG"; then
			# read-only, so that a pak can't write into NX Redux through the second address
			mount -o remount,bind,ro "$dst" 2>>"$LOG" || log "warning: $dst can be written to"
			log "bound $src -> $dst"
		else
			log "bind failed: $src -> $dst"
		fi
	done
}

unbind_dirs() {
	for d in $BIND_DIRS; do
		dst="$NEXTUI_SYS/$d"
		is_mounted "$dst" && umount "$dst" 2>>"$LOG" && log "unbound $dst"
		rmdir "$dst" 2>/dev/null
	done
	rmdir "$NEXTUI_SYS" 2>/dev/null
	return 0
}

lib_in_firmware() {
	for dir in /usr/lib /lib /usr/trimui/lib; do
		[ -e "$dir/$1" ] && return 0
	done
	return 1
}

sum_of() {
	md5sum < "$1" 2>/dev/null | cut -d' ' -f1
}

noted_sum() {   # the checksum noted when this file was copied, empty if it isn't one of ours
	awk -F'\t' -v p="$1" '$1 == p { print $2 }' "$MANIFEST"
}

forget() {
	awk -F'\t' -v p="$1" '$1 != p' "$MANIFEST" > "$MANIFEST.tmp" && mv "$MANIFEST.tmp" "$MANIFEST"
}

copy_extras() {
	mkdir -p "$STATE_DIR"
	touch "$MANIFEST"
	for pair in $EXTRA_FILES; do
		src="$PAK_DIR/${pair%%:*}"
		rel="${pair#*:}"
		dst="$SYS/$rel"
		[ -f "$src" ] || continue                  # not part of this build
		if [ -e "$dst" ]; then
			noted="$(noted_sum "$rel")"
			[ -n "$noted" ] || continue            # NX Redux ships it
			if [ "$(sum_of "$dst")" != "$noted" ]; then
				forget "$rel"                      # an NX Redux update put its version here
				log "leaving $dst to NX Redux"
				continue
			fi
			cmp -s "$src" "$dst" && continue       # already there. If not the same, this pak is newer
		else
			case "$rel" in
				lib/*) lib_in_firmware "$(basename "$rel")" && continue ;;
			esac
		fi
		mkdir -p "$(dirname "$dst")"
		if cp "$src" "$dst" 2>>"$LOG"; then
			chmod +x "$dst" 2>/dev/null
			forget "$rel"
			printf '%s\t%s\n' "$rel" "$(sum_of "$dst")" >> "$MANIFEST"
			log "added $dst"
		fi
	done
}

remove_extras() {
	[ -f "$MANIFEST" ] || return 0
	while IFS="$TAB" read -r rel noted; do
		[ -n "$rel" ] && [ -e "$SYS/$rel" ] || continue
		if [ "$(sum_of "$SYS/$rel")" = "$noted" ]; then
			rm -f "$SYS/$rel" && log "removed $SYS/$rel"
		else
			log "kept $SYS/$rel, it has changed since NX Compat put it there"
		fi
	done < "$MANIFEST"
	rm -f "$MANIFEST"
}

run_boot_hooks() {
	[ -d "$USERDATA_PATH/.hooks/boot.d" ] || return 0
	export HOOKS_PATH="$USERDATA_PATH/.hooks"
	sh "$SYS/bin/run_hooks.sh" boot.d 2>/dev/null || sh "$PAK_DIR/bin/run_hooks.sh" boot.d
	log "ran boot.d hooks"
}

register_auto() {
	unregister_auto
	mkdir -p "$(dirname "$AUTO")"
	[ -s "$AUTO" ] || printf '#!/bin/sh\n' > "$AUTO"
	{
		echo "$MARK_BEGIN"
		echo "[ -f \"$PAK_DIR/compat.sh\" ] && sh \"$PAK_DIR/compat.sh\" boot"
		echo "$MARK_END"
	} >> "$AUTO"
	chmod +x "$AUTO" 2>/dev/null
	log "registered in $AUTO"
}

unregister_auto() {
	[ -f "$AUTO" ] || return 0
	tmp="$AUTO.nxc.$$"
	awk -v b="$MARK_BEGIN" -v e="$MARK_END" '$0 == b { skip = 1; next } $0 == e { skip = 0; next } !skip' "$AUTO" > "$tmp" && cat "$tmp" > "$AUTO"
	rm -f "$tmp"
	# if only the first line is left, there was no auto.sh before us
	if [ "$(grep -cv '^#!/bin/sh$' "$AUTO" 2>/dev/null)" = "0" ]; then
		rm -f "$AUTO"
	fi
}

is_registered() {
	grep -qxF "$MARK_BEGIN" "$AUTO" 2>/dev/null
}

mount_state() {   # what the card shows at a NextUI address
	awk -v t="$1" '$2 == t { state = ($4 ~ /(^|,)ro(,|$)/) ? "there, read-only" : "there, can be written to" }
		END { print (state == "" ? "not there" : state) }' "$PROC_MOUNTS" 2>/dev/null
}

status() {
	echo "NX Compat $(cat "$PAK_DIR/version.txt" 2>/dev/null)"
	echo "NX Redux: $(is_nx_redux && head -n 1 "$SYS/version.txt" || echo "not on this card")"
	echo "Turned on: $(is_registered && echo yes || echo no)"
	echo "NX Redux's folders, seen at $NEXTUI_SYS:"
	for d in $BIND_DIRS; do
		printf '  %-8s %s\n' "$d" "$(mount_state "$NEXTUI_SYS/$d")"
	done
	echo "Files added to NX Redux's folders:"
	if [ -s "$MANIFEST" ]; then cut -f1 "$MANIFEST" | sed 's/^/  /'; else echo "  none"; fi
}

report() {   # the same as "status", kept on the card
	{ status; echo "Written on $(date '+%Y-%m-%d at %H:%M'), $1"; } > "$REPORT" 2>/dev/null
}

apply() {
	if ! is_nx_redux; then
		log "not NX Redux ($SYS/version.txt), doing nothing"
		return 1
	fi
	bind_dirs
	copy_extras
}

case "$1" in
	boot)   apply || exit 1
	        report "when the console started"
	        run_boot_hooks ;;
	on)     apply || exit 1
	        register_auto
	        report "when it was turned on"
	        exit 0 ;;
	off)    unregister_auto; unbind_dirs; remove_extras
	        rm -f "$REPORT"; rmdir "$STATE_DIR" 2>/dev/null
	        log "off" ;;
	status) status ;;
	*)      echo "usage: $0 boot|on|off|status" >&2; exit 2 ;;
esac
