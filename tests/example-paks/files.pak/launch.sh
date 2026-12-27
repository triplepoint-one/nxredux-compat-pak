#!/bin/sh
# Files, an invented pak for the tests. NX Redux ships a tool with this name, so this one would stay hidden.
cd "$(dirname "$0")" || exit 1
ls /mnt/SDCARD > /tmp/files.txt
