# Install NX Compat

This one is mostly dragging a folder onto a card. Everything here can be undone, and further down it says how.

## Before you start

| You need | Why | Where |
|---|---|---|
| A TrimUI Brick Pro with NX Redux 2.5.1 | NX Compat looks for NX Redux first and does nothing on any other system | [nxredux.com](https://nxredux.com) |
| A computer that can read the console's SD card | The pak goes onto the card by hand | A card reader does it |
| Room for a copy of the whole card | If I got something wrong, that's your way back | A folder on your computer |

## Install

1. Turn the console off and put its card into your computer.
2. Copy the whole card into a folder on your computer. If anything goes wrong later, that folder is the card you had before.
3. Download `NX-Compat-1.0.0.zip` from the [releases page](https://github.com/triplepoint-one/nxredux-compat-pak/releases) and unpack it. You get a folder called `NX Compat.pak`. To be sure the file is the right one, [check it first](#check-the-download).
4. Put that folder into `Tools/tg5040` on the card. Make the two folders if they aren't there.
5. Eject the card, put it back and start the console.
6. Open Tools and press A on NX Compat. It answers "NX Compat on".

It stays on from here, through every restart, until you open it again.

## Check that it works

Pick a pak that used to slam the door on you. If it stays open now, that's the whole test.

For a written answer, put the card into your computer and open `.userdata/tg5040/nx-compat/status.txt`. NX Compat writes it when you turn it on, and again at every start. On a Mac, press Command, Shift and the full stop in Finder to see folders that begin with a dot.

![The report of NX Compat: it is turned on, seven folders are there a second time and can only be read, four files were added, and the last line says when it was written](media/04-what-it-did-to-the-card.png)

## Check the download

An Android app carries a signature. A pak is a plain folder of scripts and can't. So there's a fingerprint: 64 letters and numbers that fit this one file and no other. It's in `SHA256SUMS.txt` on the [releases page](https://github.com/triplepoint-one/nxredux-compat-pak/releases), and GitHub shows its own count beside the zip.

1. Download `SHA256SUMS.txt` into the same folder as the zip.
2. Open a terminal in that folder. On a Mac, that's the app called Terminal: type `cd` and a space, drag the folder into its window and press Return. Then let the computer compare the two:

```bash
shasum -a 256 -c SHA256SUMS.txt
```

It should answer `NX-Compat-1.0.0.zip: OK`. If it says FAILED, throw the zip away and download it again from the releases page.

If the zip is missing, Safari has probably unpacked it for you and put it in the Bin. On Windows, `certutil -hashfile NX-Compat-1.0.0.zip SHA256` prints the fingerprint, and you compare by eye. I haven't tried that one.

It tells you that the file arrived the way I uploaded it. What it does, you can read for yourself: the scripts are in [`pak`](../pak).

## Two paks need one more thing

RetroRead and WiliWili want a library called `libcrypto.so.1.1`. NextUI has it, NX Redux doesn't. It's part of OpenSSL 1.1.0, a version its makers stopped looking after in 2019, so it isn't in the download and nobody gets it by accident. If you want those two paks, build it in:

1. Download this repository and unpack it. You need a Mac or Linux for the script. It hasn't been tried on Windows.
2. Download a NextUI release from [its release page](https://github.com/LoveRetro/NextUI/releases). It's the file whose name ends in `-all.zip`.
3. In a terminal, in the folder of this repository, run the script with that file:

```bash
sh tools/build-pak.sh ~/Downloads/NextUI-all.zip
```

4. Put the new `build/NX Compat.pak` onto the card, in place of the other one.

## Update

Put the new `NX Compat.pak` over the old one and restart the console. If it was on, it's still on, and it swaps the files it once added for the new ones.

An update of NX Redux should need nothing from you. It clears out the folders NX Compat adds to, and NX Compat puts its things back at the next start. That has worked on a pretend card. A real update hasn't happened yet.

## Remove it

1. Open NX Compat once more, so that it answers "NX Compat off".
2. Delete `Tools/tg5040/NX Compat.pak` from the card.
3. If Debug logging was on, there's a log left: `.userdata/tg5040/logs/nx-compat.txt`. Delete it too if you like it tidy.

If you deleted the pak first, nothing breaks. The three lines in `auto.sh` find no NX Compat and do nothing, and four small files stay behind in `.system`. Put the pak back, turn it off and they're gone as well.

## If something goes wrong

| You see | It means | Do this |
|---|---|---|
| "NX Compat: not NX Redux" | The console runs something else, so NX Compat did nothing | Nothing. On NextUI the paks work without it |
| NX Compat isn't in Tools | The folder sits one step too high or too low | The way to it has to read `Tools/tg5040/NX Compat.pak/launch.sh` |
| A pak still closes at once | It wants something else, or it has a fault that has nothing to do with folders | Run `python3 tools/check-pak.py` on it. For its log, turn on Debug logging in Settings, under Developer, open the pak again and look in `.userdata/tg5040/logs` |
| It says on, but after a restart the paks are lost again | Something rewrote `auto.sh`, the file that starts NX Compat | Turn NX Compat off and on again. It puts its three lines back |
| The console doesn't start as it should | It shouldn't come to this | Put the card into your computer and delete the three lines between the NX Compat marks in `.userdata/tg5040/auto.sh`. If that isn't it, copy your backup over the card |
