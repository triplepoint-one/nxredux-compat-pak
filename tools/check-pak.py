#!/usr/bin/env python3
"""Says whether a community pak made for NextUI should run on NX Redux, as it is or with NX Compat.

    tools/check-pak.py PAK.zip [PAK.pakz] [FOLDER.pak] ...

It reads the pak and never runs anything in it. It looks for the few things that differ between NextUI and
NX Redux 2.5.1 on the TrimUI Brick family (tg5040). So "should run" means that nothing NextUI-only was found.
It can't tell whether the pak has a bad day of its own.

Python 3.8 or newer, nothing to install. Exit code 0 if every pak could be read, 1 if not.
"""
import json
import os
import re
import struct
import sys
import zipfile

# The paks NX Redux 2.5.1 ships. A pak on the card with the same name stays hidden behind them.
SHIPPED = set("""Artwork Manager|Device Sync|Emulator Settings|Files|Game Tracker|Image Viewer|Media Player|
Music Player|RetroAchievements|Settings|Xtras|32X|A2600|A5200|A7800|C128|C64|COLECO|CPC|DC|DCX|EXTRAS|FBN|FC|FDS|
GB|GBA|GBC|GG|GPGX|LYNX|MD|MGBA|MSX|N64|NDS|NGP|NGPC|P8|PCE|PET|PKM|PLUS4|PRBOOM|PS|PSP|PSX|PUAE|SEGACD|SFC|SG1000|
SGB|SMS|SUPA|VB|VIC|WSC""".replace("\n", "").split("|"))

# Paks that put NextUI back, or rebuild the way the console starts
LEAVE_OUT = {
    "Updater": "it installs NextUI over NX Redux. NX Redux has an updater of its own",
    "Startup Speeder Upper": "it rebuilds the way the console starts and expects NextUI there",
}

OTHER_CONSOLES = re.compile(
    r"(^|/)(tg5050|tg4040|my355|my282|my285|h700|miyoomini|rg35xx\w*|trimuismart|m17|magicmini|rgb30|zero28|arm|arm64-h700)/")
NEXTUI_PATH = re.compile(
    rb"(?:/mnt/SDCARD|\$\{?SDCARD_PATH\}?)/\.system/(?:tg5040|\$\{?PLATFORM\}?)"
    rb"(/(?:bin|lib|cores|paks|shaders|etc|res)(?:/[A-Za-z0-9_.@-]+)?)?"
    rb"|/mnt/SDCARD/\.system/(?=[\"\x00\n])")
HOOK = re.compile(rb"\b(boot|pre-launch|post-launch|pre-sleep|post-resume)\.d\b")
FILE_NAME = re.compile(r"^(/\w+/[\w.@-]+?\.(?:elf|sh|ttf|otf|cfg|txt|json|glsl|so(?:\.\d+)*))")
FONT = b"BPreplayBold-unhinted.otf"
# NextUI's small screens for scripts. The older ones only know the BPreplay font.
HELPERS = {"minui-presenter", "minui-list", "minui-keyboard", "minui-btntest"}
BIGGEST_TEXT = 2_000_000


def read_file(path):
    with open(path, "rb") as file:
        return file.read()


def files_of(path):
    """Yields (name, size, read) for every file of a zip or a folder."""
    if os.path.isdir(path):
        for folder, _, names in os.walk(path):
            for name in names:
                full = os.path.join(folder, name)
                yield os.path.relpath(full, path).replace(os.sep, "/"), os.path.getsize(full), \
                    lambda full=full: read_file(full)
    else:
        with zipfile.ZipFile(path) as z:
            for info in z.infolist():
                if not info.is_dir():
                    yield info.filename, info.file_size, lambda info=info: z.read(info)


def libraries_wanted(data):
    """The shared libraries a 64-bit program asks for: the NEEDED entries of its dynamic section."""
    try:
        if data[:6] != b"\x7fELF\x02\x01":
            return set()
        table, size, count = (struct.unpack_from("<Q", data, 32)[0], *struct.unpack_from("<HH", data, 54))
        parts = [struct.unpack_from("<IIQQQQQQ", data, table + i * size) for i in range(count)]
        loads = [(p[3], p[2], p[5]) for p in parts if p[0] == 1]
        dynamic = next((p for p in parts if p[0] == 2), None)
        if dynamic is None:
            return set()
        wanted, strings = [], None
        for at in range(dynamic[2], dynamic[2] + dynamic[5], 16):
            tag, value = struct.unpack_from("<QQ", data, at)
            if tag == 1:
                wanted.append(value)
            elif tag == 5:
                strings = next(value - start + offset for start, offset, length in loads if start <= value < start + length)
            elif tag == 0:
                break
        return {data[strings + w:data.index(b"\0", strings + w)].decode("ascii", "replace") for w in wanted}
    except (struct.error, ValueError, StopIteration, TypeError):
        return set()


def tidy(found):
    """Programs keep their texts back to back, so a found path can run into the next one. Cut it where the file ends."""
    match = FILE_NAME.match(found)
    if match:
        return match.group(1)
    return "/bin/suspend" if found.startswith("/bin/suspend") else found


def pak_name(path, names):
    folders = sorted({m.group(1) for n in names for m in [re.search(r"([^/]+)\.pak/", n)] if m and not OTHER_CONSOLES.search(n)})
    if folders:
        return folders[0]
    return re.sub(r"(\.tg5040)?(\.pak)?(\.zip|\.pakz)?$", "", os.path.basename(path.rstrip("/"))).replace(".", " ")


def check(path):
    """Returns (name, version, verdict, reasons)."""
    paths, hooks, libraries, brought = set(), set(), set(), set()
    font = toolkit = False
    names, about = [], {}
    for name, size, read in files_of(path):
        names.append(name)
        base = name.rsplit("/", 1)[-1]
        if OTHER_CONSOLES.search(name):
            continue
        if base == "pak.json" and not about:
            try:
                about = json.loads(read().decode("utf-8", "replace"))
            except ValueError:
                about = {}
        if ".so" in base:
            brought.add(base)
        data = read()
        program = data[:4] == b"\x7fELF"
        if not program and size > BIGGEST_TEXT:
            continue
        toolkit |= b"gabagool" in data
        if program:
            libraries |= libraries_wanted(data)
        if base in HELPERS:
            font |= FONT in data and b"font1.ttf" not in data and b"fontFile" not in data
            continue
        hooks |= {m.group(1).decode() + ".d" for m in HOOK.finditer(data)}
        paths |= {tidy((m.group(1) or b"").decode("ascii", "replace")) for m in NEXTUI_PATH.finditer(data)}

    if not any(n.rsplit("/", 1)[-1] == "launch.sh" for n in names):
        raise ValueError("there is no launch.sh in it, so it isn't a pak")

    name = about.get("name") or pak_name(path, names)
    version = str(about.get("version") or "")
    needs = []
    if paths:
        shown = ", ".join(sorted(p for p in paths if p))
        needs.append("it looks for files at NextUI's address" + (f" ({shown})" if shown else ""))
    if toolkit and not paths:
        needs.append("it is built with the gabagool toolkit, which looks for theme and power button files at NextUI's address")
    if font:
        needs.append("it writes in the BPreplay font, which NX Redux 2.5.1 doesn't have")
    if "libcrypto.so.1.1" in libraries and "libcrypto.so.1.1" not in brought:
        needs.append("it wants libcrypto.so.1.1, which has to be built into NX Compat first (see docs/install.md)")
    if "boot.d" in hooks:
        needs.append("it starts something when the console starts (boot.d)")
    launcher = sorted(hooks - {"boot.d"})

    if name in LEAVE_OUT:
        return name, version, "Leave it out", [LEAVE_OUT[name]]
    if launcher:
        first = f"part of it waits for {'a call' if len(launcher) == 1 else 'calls'} that NX Redux never makes (" + ", ".join(launcher) + ")"
        return name, version, "Should run in part", [first] + needs
    if name in SHIPPED:
        needs.insert(0, f'NX Redux has a "{name}" already and shows that one. Rename the folder to see both')
        return name, version, "Already built in", needs
    if needs:
        return name, version, "Should run with NX Compat", needs
    return name, version, "Should run as it is", ["nothing NextUI-only found"]


def main(arguments):
    if not arguments or arguments[0] in ("-h", "--help"):
        print(__doc__.strip())
        return 0 if arguments else 2
    failed = 0
    for path in arguments:
        try:
            name, version, verdict, reasons = check(path)
        except (OSError, ValueError, zipfile.BadZipFile) as problem:
            print(f"{os.path.basename(path.rstrip('/'))}\n  Could not read it: {problem}\n", file=sys.stderr)
            failed = 1
            continue
        print(f"{name} {version}".rstrip())
        print(f"  {verdict}")
        for reason in reasons:
            print(f"    {reason}")
        print()
    return failed


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
