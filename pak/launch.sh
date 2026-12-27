#!/bin/sh
# Tools > NX Compat: one press turns it on, the next press turns it off.
cd "$(dirname "$0")" || exit 1

toast() {
	# NX Redux overlay-mounts its OSD at /usr/trimui/osd; fall back to silence
	script="/usr/trimui/osd/show_$1_msg.sh"
	[ -x "$script" ] && "$script" "$2" >/dev/null 2>&1
}

if sh ./compat.sh status | grep -q '^Turned on: yes'; then
	sh ./compat.sh off
	toast info "NX Compat off"
else
	if sh ./compat.sh on; then
		toast success "NX Compat on"
	else
		toast error "NX Compat: not NX Redux"
	fi
fi
sleep 2
