# Which paks run

People make paks for NextUI. These are the 155 I could find for this console on 11 December 2026: 149 from NextUI's Pak Store and six straight from GitHub. Every file in them was read and compared with what NX Redux 2.5.1 brings. That's reading, so every answer here says "should". On 27 December 2026 a real Brick Pro had its say about [21 of them](#what-a-real-console-said).

The whole table, with the reason next to every pak: [compatibility.tsv](../lists/compatibility.tsv). GitHub shows it with a search box on top.

| Answer | Paks | What it means |
|---|---|---|
| Should run as it is | 63 | Nothing in it needs NextUI. Copy it over |
| Should run with NX Compat | 66 | It looks for something at NextUI's address, or wants a file NX Redux doesn't have |
| Already built in | 19 | NX Redux brings the same thing |
| Should run in part | 5 | One part of it waits for calls that only NextUI makes |
| Leave it out | 2 | It would put NextUI back, or change the way the console starts |

## What a real console said

A TrimUI Brick Pro with NX Redux 2.5.1. "Opens" means the pak started and its menu was there. Whether all of its corners work is another evening.

| Pak | Version | What happened |
|---|---|---|
| [Tailscale](https://github.com/ben16w/minui-tailscale) | 2.0.0 | Closes at once. With NX Compat on, it opens |
| [Cloud Backups](https://github.com/ben16w/minui-cloud-backups) | 2.0.2 | Closes at once. With NX Compat on, it opens |
| [Aesthetics](https://github.com/redria7/nextui-aesthetics) | 1.1.0 | Closes at once. With NX Compat on, it opens |
| [Brick Controller](https://github.com/aaaldo/brick-controller) | 1.2.0 | Opens without NX Compat |
| [Central Scrutinizer](https://github.com/Helaas/nextui-CentralScrutinizer-pak) | 0.3.0 | Opens without NX Compat |
| [Fontleroy](https://github.com/ericreinsmidt/nextui-fontleroy) | 0.2.0 | Opens without NX Compat |
| [Moonlight](https://github.com/richieszemeredi/nextui-moonlight-pak) by richieszemeredi | 0.1.0 | Opens without NX Compat |
| [NextFeed](https://github.com/ericreinsmidt/nextui-rss-reader) | 1.3.0 | Opens without NX Compat |
| [Nimbus](https://github.com/ericreinsmidt/nextui-nimbus) | 1.2.0 | Opens without NX Compat |
| [Shaper](https://github.com/icoreee/nextui-shaper-pak) | 1.0.1 | Opens without NX Compat |
| [SideB](https://github.com/CharlexH/SideB) | 1.2.2 | Opens without NX Compat. It plays MP3s from its import folder, no FLAC, and freezes on Y when there are no songs |
| [Trimpod Classic](https://github.com/tyrannotorus/c-trimui-trimpod-classic-pak) | 1.1.1 | Opens without NX Compat |
| [Boombrick](https://github.com/ujjwal313/boombrick) | 0.7.1 | Opens. Tried with NX Compat on |
| [Mono](https://github.com/Berckan/mono) | 1.9.5 | Opens. Tried with NX Compat on |
| [NothingClock](https://github.com/Lin0u0/NextUI-NothingClock-Pak) | 0.1.1 | Opens. Tried with NX Compat on |
| [RaceSlate](https://github.com/Lin0u0/nextui-raceslate-pak) | 0.1.0 | Opens. Tried with NX Compat on |
| [SDLReader](https://github.com/Helaas/SDLReader-brick) | 2.5.3 | Opens. Tried with NX Compat on |
| [Speed](https://github.com/evolver79/nextui-speed-pak) | 1.2.0 | Opens. Tried with NX Compat on |
| [Music Player Scrobbler](https://github.com/ExpandedPlum/trimui-brick-music-player-with-scrobbling-pak) | 0.4.2 | Opens, if its folder is called `Music Player Scrobbler.pak`. Under its first name NX Redux's music player wins |
| [ClassicPod](https://github.com/thanhhaiwork1998/ClassicPod) | 1.0.1 | Opens, and closes when it should play music. It finds an old sound library on the console before the one it brings |
| [UIPod](https://github.com/famiclone/UIPod) | 0.13.4 | Doesn't open, with or without NX Compat. It gives itself three seconds to start, and that's too short here |

All of these paks were made for NextUI, so none of this is their authors' fault.

## What the 66 look for

34 of them look for a program, a font or a folder at NextUI's address. 24 write in the BPreplay font, which NX Redux 2.5.1 doesn't have. Seven are built with a toolkit that looks for theme and power button files at NextUI's address. Two run a helper script of NextUI's, and two want an old library that you have to [build in](install.md#two-paks-need-one-more-thing). Three have more than one of these reasons.

## What they do without NX Compat

An empty drawer doesn't stop every pak.

| Paks | Without NX Compat | How we know |
|---|---|---|
| Tailscale, Cloud Backups and Aesthetics | Close at once | Tested on the Brick Pro. The first two were also [reported](https://github.com/nx-redux/nx-handheld/issues/363) to NX Redux and tried again by its maintainer |
| Brick Controller, Central Scrutinizer, Fontleroy, Moonlight, NextFeed, Nimbus, Shaper, SideB and Trimpod Classic | Open. Something further in may still miss a file | Tested on the Brick Pro |
| UIPod | Doesn't open, and NX Compat doesn't change that | Tested on the Brick Pro |
| The other 22 with the BPreplay font | May close at once, as Tailscale and Cloud Backups do | They look for the same font |
| The seven with the toolkit | Should open, in the toolkit's colours. The power button may not put the console to sleep | Read in the [toolkit's source](https://github.com/BrandonKowalski/gabagool). We read the same out of Aesthetics, and it closed |
| The other 24 | Nobody has looked yet | |

NX Redux put the BPreplay font back on 14 December 2026, after version 2.5.1. From its next version on, 21 of the 66 should run without NX Compat. The other three with that font look for something else too.

One of the 66 is the Pak Store itself. Its shelves are stocked for NextUI, so look a pak up in the table before you install it from there.

## Paks that run in part

| Pak | By | What stays quiet |
|---|---|---|
| [Audiobookshelf](https://github.com/ExpandedPlum/ABS-NextUi) | ExpandedPlum | What it does before a game, after a game and before sleep |
| [Auto Power Off](https://github.com/lmerriam/nextui-auto-power-off) | lmerriam | What it does before sleep and after waking up |
| [Immich Sync](https://github.com/amn-96/nextui-immich-screenshot-sync) | amn-96 | What it does before a game, after a game, before sleep and after waking up |
| [Lodor](https://github.com/lodordev/lodor-nextui) | lodordev | What it does before a game and after a game |
| [Shortcuts](https://github.com/Helaas/nextui-shortcuts-pak) | Helaas | What it does after a game |

## Paks to leave out

| Pak | By | Why |
|---|---|---|
| [Startup Speeder Upper](https://github.com/pvaibhav/nextui-startup-speeder-upper-pak) | pvaibhav | Rebuilds the way the console starts and expects NextUI there |
| [Updater](https://github.com/LoveRetro/nextui-updater-pak) | LanderN | Installs NextUI over NX Redux. NX Redux has an updater already |

## Paks NX Redux makes unnecessary

If a pak has the same folder name as something NX Redux ships, the console shows NX Redux's. Rename the pak's folder if you want both.

| Pak | By | What NX Redux has |
|---|---|---|
| [Another Cheat Downloader](https://github.com/ExpandedPlum/another-nextui-cheat-downloader) | ExpandedPlum | The cheat database in Xtras |
| [Artwork Scraper](https://github.com/josegonzalez/minui-artwork-scraper-pak) | josegonzalez | Artwork Manager |
| [Cheat Downloader Offline](https://github.com/nborodikhin/nextui-cheat-downloader-alt) | nborodikhin | The cheat database in Xtras |
| [DC](https://github.com/josegonzalez/minui-dreamcast-pak) | josegonzalez | DC |
| [Gallery](https://github.com/josegonzalez/minui-gallery-pak) | josegonzalez | Image Viewer |
| [Gen1Recomp](https://github.com/carroarmato0/NextUI-Gen1Recomp-Pak) | Carroarmato0 | Pokemon Gen1Recomp++ in Xtras |
| [GPGX](https://github.com/Helaas/nextui-gppx-pak) | Helaas | GPGX |
| [Media Player](https://github.com/josegonzalez/trimui-brick-media-player-pak) | josegonzalez | Media Player |
| [Music Player](https://github.com/ExpandedPlum/trimui-brick-music-player-with-scrobbling-pak) | ExpandedPlum | Music Player. The pak adds Last.fm scrobbling |
| [Music Player](https://github.com/nborodikhin/nextui-music-player) | nborodikhin | Music Player. The pak adds internet radio and playlists |
| [N64](https://github.com/josegonzalez/minui-n64-pak) | josegonzalez | N64 |
| [NDS](https://github.com/josegonzalez/minui-nintendo-ds-pak) | josegonzalez | NDS |
| [Netplay](https://github.com/bmpriest/retro-netplay) | bmpriest | Netplay in the game menu |
| [PICO](https://github.com/josegonzalez/minui-pico-8-pak) | josegonzalez | P8, and Splore in Xtras |
| [PORTS](https://github.com/ben16w/minui-portmaster) | ben16w | PortMaster in Xtras |
| [PSP](https://github.com/ben16w/minui-psp) | ben16w | PSP |
| [Screenshot Monitor](https://github.com/josegonzalez/minui-screenshot-monitor-pak) | josegonzalez | The screenshot and screen recorder buttons |
| [Screenshots](https://github.com/mikecosentino/Screenshots) | mikecosentino | Image Viewer |
| [WSC](https://github.com/alecrem/Trimui-Brick-WSC) | alecrem | WSC |

## A pak that isn't in the table

Ask the checker. It uses the same rules:

```bash
python3 tools/check-pak.py ~/Downloads/SomePak.pak.zip
```

If your console disagrees with an answer on this page, the console is right. Tell us, and the table gets corrected.
