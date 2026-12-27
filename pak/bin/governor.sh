#!/bin/sh
# governor.sh: sets how fast the processor runs, the way NextUI's script of the same name does.
# Community paks call "$SYSTEM_PATH/bin/governor.sh <mode>", and NX Redux doesn't ship it.
# Rewritten from NextUI's governor.sh by LoveRetro and contributors, GPL-3.0 at the time (commit 1860006,
# https://github.com/LoveRetro/NextUI). It picks the same speeds, for the one processor group of the tg5040.
# Modes: auto (schedutil, the top step held back), performance (full speed), powersave (conservative, middle step)

MODE="${1:-auto}"
POLICY=/sys/devices/system/cpu/cpufreq/policy0
[ -f "$POLICY/scaling_available_frequencies" ] || exit 0

FREQS=$(tr ' ' '\n' < "$POLICY/scaling_available_frequencies" | grep -v '^$' | sort -n)
COUNT=$(echo "$FREQS" | wc -l)
MIN=$(echo "$FREQS" | head -n 1)

case "$MODE" in
	auto)        GOV=schedutil;    MAX=$(echo "$FREQS" | tail -n 2 | head -n 1) ;;
	performance) GOV=performance;  MAX=$(echo "$FREQS" | tail -n 1) ;;
	powersave)   GOV=conservative; MAX=$(echo "$FREQS" | sed -n "$(( (COUNT + 1) / 2 ))p") ;;
	*) echo "governor.sh: unknown mode '$MODE' (auto|performance|powersave)" >&2; exit 1 ;;
esac

echo "$GOV" > "$POLICY/scaling_governor" 2>/dev/null
echo "$MIN" > "$POLICY/scaling_min_freq" 2>/dev/null
echo "$MAX" > "$POLICY/scaling_max_freq" 2>/dev/null
exit 0
