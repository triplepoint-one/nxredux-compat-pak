#!/bin/sh
# Moon Phase, an invented pak for the tests. It looks for a program and a font at NextUI's address.
cd "$(dirname "$0")" || exit 1
night="$(/mnt/SDCARD/.system/tg5040/bin/nextval.elf moon 2>/dev/null)"
echo "Tonight: ${night:-ask a cat}" > /tmp/moon.txt
echo "Font: /mnt/SDCARD/.system/tg5040/res/font1.ttf" >> /tmp/moon.txt
