#!/bin/sh
# Toast Timer, an invented pak for the tests. It keeps to itself, so it needs nothing from NextUI.
cd "$(dirname "$0")" || exit 1
left="${1:-150}"
while [ "$left" -gt 0 ]; do
	sleep 1
	left=$((left - 1))
done
echo "Toast."
