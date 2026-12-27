# How NX Compat works

A pak made for NextUI asks for `.system/tg5040/bin`. NX Redux keeps that folder at `.system/bin`. NX Compat makes the first address open the second folder, and does it again at every start.

```mermaid
flowchart LR
  pak["A pak made for NextUI"] -->|"looks in .system/tg5040/bin"| second["The second address, read-only"]
  second -->|"is the same folder as"| real[".system/bin, where NX Redux keeps it"]
  start["The console starts"] --> auto["auto.sh"]
  auto --> compat["compat.sh"]
  compat -->|"opens every time"| second
  compat -->|"adds where missing"| files["Two scripts and a font"]
```

| Part | Where | What it does |
|---|---|---|
| The switch | `pak/launch.sh` | Runs when you press A in Tools. Turns NX Compat on or off and says which |
| The work | `pak/compat.sh` | Shows the folders, adds the files, takes both back, and leaves a report on the card |
| The missing files | `pak/bin`, `pak/res` | Two scripts and a font that NextUI has and NX Redux doesn't |
| The builder | `tools/build-pak.sh` | Puts the pak and its zip together in `build` |
| The checker | `tools/check-pak.py` | Reads a pak on your computer and says whether it should run |
| The fetcher | `tools/fetch-paks.sh` | Downloads the first set and lays it out like a card |
| The lists | `lists` | The answer for 155 paks, and the 22 of the first set with their checksums |

## Decisions worth knowing

1. It shows the folders a second time and copies nothing. Copies would take space and be out of date after the next NX Redux update. An SD card's file system can't hold links, so NX Compat asks the console's Linux to mount each folder at a second place. That lasts until the console is switched off, which is why it happens at every start.
2. The second address can only be read. A pak that has ideas about writing into NX Redux gets an error there, and NX Redux stays as it was.
3. It looks for NX Redux first. The first line of `.system/version.txt` has to say so. On NextUI the paks' address exists already, and NX Compat would only stand in the way.
4. Every file it adds is written down with its fingerprint. Turning it off removes a file only if the fingerprint still fits. If an update has put something else there, it stays.
5. The font gets one extra line break at its end when the pak is built. No program that reads fonts looks at it. It lets NX Compat tell its copy from the same font in a later NX Redux.
6. Three lines go into `.userdata/tg5040/auto.sh`, between two marks. NX Redux runs that file at every start and its updates leave it alone. Whatever else is in the file stays where it was.
7. The report goes into NX Compat's folder on the card, `.userdata/tg5040/nx-compat`, and not to the logs. NX Redux keeps those in memory and forgets them, unless Debug logging is on. The first version learned that on the console.

## What it changes on the card

While it's on, NX Redux's folders show up a second time under `.system/tg5040`. That view is gone at every shutdown and comes back at every start, thanks to three lines in a file called `auto.sh`. Four small files go into NX Redux's folders. A note of what was added and a short report go into `.userdata/tg5040/nx-compat`.

## The numbers

| What | Value | How it was measured |
|---|---|---|
| Paks looked at | 155 | 149 from NextUI's Pak Store and six straight from GitHub, all made for this console, 11 December 2026 |
| Should run with NX Compat | 66 | Every file of every pak was read and compared with NX Redux 2.5.1 |
| Should run as they are | 63 | The same reading |
| Built into NX Redux already | 19 | Same name as something NX Redux ships |
| Should run in part, or better left out | 5 and 2 | The same reading |
| Opened on a real Brick Pro | 21 | 27 December 2026. Three close without NX Compat and open with it. Nine open either way, and seven more gave no trouble. UIPod doesn't open, and ClassicPod closes when it should play music |
| Files it adds to NX Redux's folders | 4 | Two scripts, and one font under two names |
| Checks on the pretend card | 41 of 41 pass | `tests/test-compat.sh`, 27 December 2026 |

## Run the tests

```bash
sh tests/test-compat.sh
python3 tests/test-check-pak.py
```

The first one builds a pretend SD card in a temporary folder and puts NX Compat through 41 checks on it: on, off, restart, NX Redux update, newer NX Compat, and a NextUI card that has to be left alone. Small stand-ins take the place of `mount` and `umount`. The second one runs 12 tests on the checker with invented paks. Together they take a few seconds and need no console, no card and no administrator password.
