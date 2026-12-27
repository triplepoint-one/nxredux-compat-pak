#!/bin/sh
# Tests NX Compat on a computer. compat.sh runs against a pretend SD card in a temporary folder, with
# stand-ins for mount and umount, so nothing here needs a console, a card or root. It runs under dash
# where there is one, to stay close to the console's shell.
# usage: tests/test-compat.sh
set -u
HERE="$(cd "$(dirname "$0")/.." && pwd)"
PAK_SRC="$HERE/pak"
T="$(mktemp -d)"
trap 'rm -rf "$T"' EXIT
SH="$(command -v dash || command -v sh)"
fails=0
ok()   { echo "ok   $*"; }
bad()  { echo "FAIL $*"; fails=$((fails + 1)); }
check() { if eval "$2"; then ok "$1"; else bad "$1"; fi; }

# --- fake card: NX Redux layout -------------------------------------------
SD="$T/SDCARD"
mkdir -p "$SD/.system/bin" "$SD/.system/lib" "$SD/.system/cores" "$SD/.system/paks/Emus/GB.pak" \
         "$SD/.system/shaders" "$SD/.system/etc/wifi" "$SD/.system/res" "$SD/.userdata/tg5040/logs"
printf 'NXRedux-v2.5.1\n4a5bf029\n' > "$SD/.system/version.txt"
echo nx > "$SD/.system/bin/nextval.elf"
echo nx-font > "$SD/.system/res/font1.ttf"
echo "nx-owned" > "$SD/.system/res/BPreplayBold-unhinted_b.otf"   # pretend NX Redux ships this one

# pak installed where the Pak Store layout puts it, with test assets
PAK="$SD/Tools/tg5040/NX Compat.pak"
mkdir -p "$PAK"
cp -R "$PAK_SRC/." "$PAK/"
mkdir -p "$PAK/res" "$PAK/lib"
echo font > "$PAK/res/BPreplayBold-unhinted.otf"
echo font-b > "$PAK/res/BPreplayBold-unhinted_b.otf"
echo crypto > "$PAK/lib/libcrypto.so.1.1"

# user's own auto.sh content must survive
printf '#!/bin/sh\necho user-line\n' > "$SD/.userdata/tg5040/auto.sh"

# --- shims ------------------------------------------------------------------
mkdir -p "$T/bin"
MOUNTS="$T/mounts"; : > "$MOUNTS"
cat > "$T/bin/mount" <<EOF
#!/bin/sh
echo "mount \$*" >> "$T/calls"
if [ "\$1" = "--bind" ]; then echo "shim \$3 none rw 0 0" >> "$MOUNTS"; fi
if [ "\$2" = "remount,bind,ro" ]; then sed "s# \$3 none rw # \$3 none ro #" "$MOUNTS" > "$MOUNTS.tmp"; mv "$MOUNTS.tmp" "$MOUNTS"; fi
exit 0
EOF
cat > "$T/bin/umount" <<EOF
#!/bin/sh
echo "umount \$*" >> "$T/calls"
grep -v " \$1 " "$MOUNTS" > "$MOUNTS.tmp"; mv "$MOUNTS.tmp" "$MOUNTS"
EOF
printf '#!/bin/sh\nexit 0\n' > "$T/bin/sleep"   # launch.sh waits for its message to be read. The test doesn't
chmod +x "$T/bin/mount" "$T/bin/umount" "$T/bin/sleep"
: > "$T/calls"

# NX Redux keeps logs in memory unless Debug logging is on, so LOGS_PATH is outside the card here too
STATUS="$SD/.userdata/tg5040/nx-compat/status.txt"

press_a() {   # what Tools does when somebody opens NX Compat
	env PATH="$T/bin:$PATH" SDCARD_PATH="$SD" PLATFORM=tg5040 USERDATA_PATH="$SD/.userdata/tg5040" \
		LOGS_PATH="$T/nx-logs" NXC_PROC_MOUNTS="$MOUNTS" "$SH" "$PAK/launch.sh"
}

whole_card() {   # every folder, and every file with its checksum
	(cd "$SD" && find . -type d | sort && find . -type f -exec cksum {} + | sort)
}

run() {
	env PATH="$T/bin:$PATH" SDCARD_PATH="$SD" PLATFORM=tg5040 USERDATA_PATH="$SD/.userdata/tg5040" \
		LOGS_PATH="$T/nx-logs" NXC_PROC_MOUNTS="$MOUNTS" "$SH" "$PAK/compat.sh" "$@"
}

# --- one press, and another one ----------------------------------------------
whole_card > "$T/before"
press_a
check "first press: it is on, with all 7 folders" 'run status | grep -qx "Turned on: yes" && [ "$(run status | grep -c "there, read-only$")" = 7 ]'
press_a
whole_card > "$T/after"
check "second press: the card is exactly as it was" 'cmp -s "$T/before" "$T/after"'
: > "$T/calls"

# --- on ---------------------------------------------------------------------
run on
check "on: 7 dirs bound" '[ "$(grep -c "^mount --bind" "$T/calls")" = 7 ]'
check "on: binds are remounted read-only" '[ "$(grep -c "remount,bind,ro" "$T/calls")" = 7 ]'
check "on: bin bound at NextUI path" 'grep -q " $SD/.system/tg5040/bin " "$MOUNTS"'
check "on: run_hooks.sh added" '[ -f "$SD/.system/bin/run_hooks.sh" ]'
check "on: governor.sh added" '[ -f "$SD/.system/bin/governor.sh" ]'
check "on: BPreplay font added" '[ "$(cat "$SD/.system/res/BPreplayBold-unhinted.otf")" = font ]'
check "on: NX Redux file not overwritten" '[ "$(cat "$SD/.system/res/BPreplayBold-unhinted_b.otf")" = nx-owned ]'
check "on: libcrypto added" '[ -f "$SD/.system/lib/libcrypto.so.1.1" ]'
check "on: manifest lists only our 4 files" '[ "$(wc -l < "$SD/.userdata/tg5040/nx-compat/copied.txt" | tr -d " ")" = 4 ]'
check "on: user auto.sh line kept" 'grep -q "^echo user-line$" "$SD/.userdata/tg5040/auto.sh"'
check "on: registered once" '[ "$(grep -c "NX Compat (managed" "$SD/.userdata/tg5040/auto.sh")" = 1 ]'

check "status: says it is on" 'run status | grep -qx "Turned on: yes"'
check "status: all 7 folders are there and read-only" '[ "$(run status | grep -c "there, read-only$")" = 7 ]'
check "status: names the files it added" 'run status | grep -qx "  res/BPreplayBold-unhinted.otf"'
check "status: the report is on the card, with logs kept in memory" 'grep -qx "Turned on: yes" "$STATUS" && [ "$(grep -c "there, read-only$" "$STATUS")" = 7 ]'

# --- on again: idempotent ----------------------------------------------------
run on
check "on twice: no extra binds" '[ "$(grep -c "^mount --bind" "$T/calls")" = 7 ]'
check "on twice: still registered once" '[ "$(grep -c "NX Compat (managed" "$SD/.userdata/tg5040/auto.sh")" = 1 ]'

# --- auto.sh line actually runs compat.sh boot, and boot.d hooks fire -------
mkdir -p "$SD/.userdata/tg5040/.hooks/boot.d"
printf '#!/bin/sh\necho "$HOOK_PHASE" > "%s/hook-ran"\n' "$T" > "$SD/.userdata/tg5040/.hooks/boot.d/10-test.sync.sh"
: > "$MOUNTS"   # simulate reboot: binds gone
rm -f "$STATUS"
env PATH="$T/bin:$PATH" SDCARD_PATH="$SD" PLATFORM=tg5040 USERDATA_PATH="$SD/.userdata/tg5040" \
	LOGS_PATH="$T/nx-logs" NXC_PROC_MOUNTS="$MOUNTS" "$SH" "$SD/.userdata/tg5040/auto.sh" > "$T/auto.out"
check "boot via auto.sh: user line still runs" 'grep -q user-line "$T/auto.out"'
check "boot via auto.sh: binds restored" '[ "$(wc -l < "$MOUNTS" | tr -d " ")" = 7 ]'
check "boot via auto.sh: a new report on the card, from this start" 'grep -q "when the console started$" "$STATUS" && [ "$(grep -c "there, read-only$" "$STATUS")" = 7 ]'
check "boot via auto.sh: boot.d hook ran with HOOK_PHASE=boot" '[ "$(cat "$T/hook-ran" 2>/dev/null)" = boot ]'

# --- off --------------------------------------------------------------------
run off
check "off: unregistered" '! grep -q "NX Compat" "$SD/.userdata/tg5040/auto.sh"'
check "off: user auto.sh kept" 'grep -q "^echo user-line$" "$SD/.userdata/tg5040/auto.sh"'
check "off: all unmounted" '[ ! -s "$MOUNTS" ]'
check "off: our files removed" '[ ! -e "$SD/.system/bin/run_hooks.sh" ] && [ ! -e "$SD/.system/res/BPreplayBold-unhinted.otf" ] && [ ! -e "$SD/.system/lib/libcrypto.so.1.1" ]'
check "off: NX Redux files untouched" '[ -f "$SD/.system/bin/nextval.elf" ] && [ "$(cat "$SD/.system/res/BPreplayBold-unhinted_b.otf")" = nx-owned ]'
check "off: mountpoint dirs cleaned" '[ ! -d "$SD/.system/tg5040" ]'

check "off: the folder with its notes is gone" '[ ! -e "$SD/.userdata/tg5040/nx-compat" ]'
check "status: says it is off, and nothing is left" 'run status | grep -qx "Turned on: no" && ! run status | grep -q "read-only" && run status | grep -qx "  none"'

# --- auto.sh created by us is removed again ---------------------------------
rm -f "$SD/.userdata/tg5040/auto.sh"
run on; run off
check "off: auto.sh we created is deleted" '[ ! -e "$SD/.userdata/tg5040/auto.sh" ]'

# --- an NX Redux update that ships one of our files itself ------------------
# The updater deletes bin and lib, then unpacks over the rest. From then on the font is NX Redux's.
printf 'NXRedux-v2.5.1\n' > "$SD/.system/version.txt"; : > "$MOUNTS"
run on
rm -rf "$SD/.system/bin" "$SD/.system/lib"; mkdir -p "$SD/.system/bin" "$SD/.system/lib"
printf 'NXRedux-v9.9.9\n' > "$SD/.system/version.txt"
echo "font from NX Redux" > "$SD/.system/res/BPreplayBold-unhinted.otf"
: > "$MOUNTS"   # the console restarts
run boot
check "after an update: our scripts are back" '[ -f "$SD/.system/bin/run_hooks.sh" ] && [ -f "$SD/.system/bin/governor.sh" ]'
check "after an update: NX Redux's new font is left alone" '[ "$(cat "$SD/.system/res/BPreplayBold-unhinted.otf")" = "font from NX Redux" ]'
run off
check "off after an update: NX Redux's new font stays" '[ "$(cat "$SD/.system/res/BPreplayBold-unhinted.otf" 2>/dev/null)" = "font from NX Redux" ]'
check "off after an update: our scripts are gone" '[ ! -e "$SD/.system/bin/run_hooks.sh" ] && [ ! -e "$SD/.system/bin/governor.sh" ]'
rm -f "$SD/.system/res/BPreplayBold-unhinted.otf"

# --- a newer NX Compat replaces its files, and still cleans up after itself --
run on
echo "# a newer version" >> "$PAK/bin/governor.sh"
run boot
check "newer pak: the card gets the new file" 'cmp -s "$PAK/bin/governor.sh" "$SD/.system/bin/governor.sh"'
run off
check "newer pak: off still removes it" '[ ! -e "$SD/.system/bin/governor.sh" ]'

# --- refuses to run on NextUI ------------------------------------------------
printf 'NextUI-20261013-0\n' > "$SD/.system/version.txt"
: > "$T/calls"
run on
check "NextUI card: does nothing" '[ ! -s "$T/calls" ] && [ ! -e "$SD/.userdata/tg5040/auto.sh" ] && [ ! -e "$SD/.userdata/tg5040/nx-compat" ]'

# --- run_hooks.sh semantics -------------------------------------------------
H="$T/hooks/.hooks/post-launch.d"; mkdir -p "$H"
printf 'echo a >> "%s/order"\n' "$T" > "$H/10-a.sync.sh"
printf 'echo b >> "%s/order"\n' "$T" > "$H/20-b.sync.sh"
printf 'exit 3\n' > "$H/15-fail.sync.sh"
env USERDATA_PATH="$T/hooks" "$SH" "$PAK_SRC/bin/run_hooks.sh" post-launch.d; rc=$?
check "run_hooks: exit 0 even if a hook fails" '[ "$rc" = 0 ]'
check "run_hooks: name order" '[ "$(tr -d "\n" < "$T/order")" = ab ]'

echo
[ "$fails" = 0 ] && echo "all passed" || echo "$fails failed"
exit "$fails"
