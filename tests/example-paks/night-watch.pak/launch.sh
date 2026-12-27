#!/bin/sh
# Night Watch, an invented pak for the tests. It asks NextUI's launcher to call it after every sleep.
cd "$(dirname "$0")" || exit 1
HOOKS="$USERDATA_PATH/.hooks/post-resume.d"
mkdir -p "$HOOKS"
printf '#!/bin/sh\ndate >> "%s/woke-up.txt"\n' "$USERDATA_PATH" > "$HOOKS/night-watch.sh"
