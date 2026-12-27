# What it can't do, and what was tested

## Limits

1. It has met one console: a TrimUI Brick Pro with NX Redux 2.5.1. NX Redux runs on other consoles too, and NX Compat hasn't been tried on them.
2. Five paks stay partly quiet: Audiobookshelf, Auto Power Off, Immich Sync, Lodor and Shortcuts. They want to be called before a game, after a game or around sleep. NextUI makes those calls, NX Redux doesn't, and NX Compat can't make them for it.
3. "Should run" is a forecast. It means that nothing in the pak's files needs something NX Redux doesn't have. 21 paks have been opened on the console and 134 haven't. The forecast missed twice: UIPod doesn't open, and ClassicPod closes when it should play music.
4. "Opens" is what was checked. Nobody has gone through every menu of every pak.
5. Not every pak among the 66 is lost without NX Compat. Nine of them open either way. NX Redux has put the BPreplay font back for its next version, and that should settle 21 more. [The list](compatibility.md#what-they-do-without-nx-compat) says how we know.
6. RetroRead and WiliWili need a library that isn't in the download. [Install](install.md#two-paks-need-one-more-thing) says how to build it in.
7. It was written for NX Redux 2.5.1. A later version may move its folders again. If it brings one of the missing files itself, NX Compat leaves that one alone.
8. The scripts for the computer were run on a Mac. Linux should do. Windows hasn't been tried.
9. The paks in the first set belong to their authors, who can move or replace a file any day. The fetcher then stops, because the checksum doesn't fit.

## Tested where

"Tested" means it ran on the real thing. "Bench only" means something stood in for the real thing. "Not tested yet" means nobody has run it. The console was a TrimUI Brick Pro, version 1.1.2, with NX Redux 2.5.1. Version 1.0.0 is beta.2 with a new number, so what beta.2 did counts for it.

| Feature | State | On what | Version and day |
|---|---|---|---|
| Paks that close without NX Compat and open with it | Tested | The Brick Pro, with Tailscale, Cloud Backups and Aesthetics | 1.0.0-beta.1, 27 December 2026 |
| Adding the missing files | Tested | The Brick Pro. All four were noted on the card with the right fingerprints | 1.0.0-beta.1, 27 December 2026 |
| Coming back at every start | Tested | The Brick Pro, restarted, then Tailscale | 1.0.0-beta.1, 27 December 2026 |
| Turning it off | Tested | The Brick Pro, turned off and restarted. Tailscale closed again | 1.0.0-beta.1, 27 December 2026 |
| Leaving the card as it was after turning it off | Bench only | A pretend card on a Mac, every file compared | 1.0.0-beta.2, 27 December 2026 |
| The second address is read-only | Tested | The Brick Pro, after a restart. Its report lists all seven folders as there and read-only | 1.0.0-beta.2, 27 December 2026 |
| The report on the card | Tested | The Brick Pro. Read from its card after a restart. beta.1 wrote it into the console's memory, where nobody found it | 1.0.0-beta.2, 27 December 2026 |
| Surviving an NX Redux update | Bench only | The same pretend card, the update acted out | 1.0.0-beta.2, 27 December 2026 |
| Doing nothing on a NextUI card | Bench only | A pretend NextUI card | 1.0.0-beta.2, 27 December 2026 |
| Running the paks' `boot.d` scripts | Bench only | The same pretend card | 1.0.0-beta.2, 27 December 2026 |
| The pak checker | Tested | macOS 27.3, Python 3.9.6: 12 tests, and 27 real paks compared with the list | 1.0.0-beta.1, 23 December 2026. The 12 tests again on 27 December |
| Building the pak | Tested | macOS 27.3 | 1.0.0-beta.2, 27 December 2026 |
| Building it with a NextUI release | Tested | macOS 27.3 | 1.0.0-beta.1, 23 December 2026 |
| Fetching the first set | Bench only | macOS 27.3. The files were on the computer already and went through the checksums and the unpacking. All 22 addresses answered on 27 December | 1.0.0-beta.1, 23 December 2026 |
| 21 of the 155 paks | Tested | Opened on the Brick Pro. [What happened](compatibility.md#what-a-real-console-said) | 1.0.0-beta.1, 27 December 2026 |
| The other 134 paks | Bench only | Every file read and compared with NX Redux 2.5.1 | 11 December 2026 |

## The console's turn

These are the questions for the real Brick Pro, and what it has answered so far.

| Question | Answer |
|---|---|
| Does NX Compat show up in Tools and turn on? | Yes |
| Does a pak open that closed at once before? | Yes, three: Tailscale, Cloud Backups and Aesthetics |
| Which paks of the first set open without NX Compat, though they look for NextUI's folders? | Brick Controller, Central Scrutinizer, Fontleroy, Moonlight, NextFeed, Nimbus, Shaper and Trimpod Classic |
| Is everything still there after a restart? | Yes, checked with Tailscale |
| Is it gone after turning it off and a restart? | Yes, Tailscale closes again |
| Does the report list seven folders as there and read-only? | Yes, all seven, and the four added files |
| Does it come back by itself after an NX Redux update? | Not tested yet |
