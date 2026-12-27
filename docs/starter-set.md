# A first set of 22 paks

An empty Tools menu is a sad sight, so here's a set to begin with: music players, a clock, the weather, a few helpers and four more emulators. All of it is other people's work. Nothing of theirs is in this repository, only the addresses of their release pages.

## Get it

You need a Mac or Linux, about 1.2 GB of free space and an internet connection.

```bash
sh tools/fetch-paks.sh
```

The script downloads 375 MB, compares every file with its checksum, unpacks it and puts the result into `build/card`, NX Compat included. Copy what's inside that folder onto the SD card. Then open NX Compat once, because three of the 22 close at once without it.

It reads [starter-set.tsv](../lists/starter-set.tsv). Cross out the lines you don't want, or add some.

## Music

| Pak | By | What it is | Needs NX Compat |
|---|---|---|---|
| [Trimpod Classic](https://github.com/tyrannotorus/c-trimui-trimpod-classic-pak) | tyrannotorus | A player with a wheel in its heart, themes and visualisers | To be safe |
| [Mono](https://github.com/Berckan/mono) | berckan | Local music, Spotify Connect, Bluetooth and an equaliser | No |
| [Boombrick](https://github.com/ujjwal313/boombrick) | ujjwal313 | Local and streamed music with lyrics. Plays on while you're in a game | No |
| [Music Player Scrobbler](https://github.com/ExpandedPlum/trimui-brick-music-player-with-scrobbling-pak) | ExpandedPlum | NextUI's music player, and it keeps a log for Last.fm | No |

## Good to know

| Pak | By | What it is | Needs NX Compat |
|---|---|---|---|
| [RaceSlate](https://github.com/Lin0u0/nextui-raceslate-pak) | Lin0u0 | The racing calendar, results and standings | No |
| [NothingClock](https://github.com/Lin0u0/NextUI-NothingClock-Pak) | Lin0u0 | A clock made of dots | No |
| [Nimbus](https://github.com/ericreinsmidt/nextui-nimbus) | Eric Reinsmidt | The weather | To be safe |
| [NextFeed](https://github.com/ericreinsmidt/nextui-rss-reader) | Eric Reinsmidt | News feeds, RSS and Atom | To be safe |
| [Speed](https://github.com/evolver79/nextui-speed-pak) | evolver79 | Says how good the Wi-Fi is where you're sitting | No |
| [SDLReader](https://github.com/Helaas/SDLReader-brick) | Helaas | Books and comics: PDF, EPUB, CBZ | No |

## Looks

| Pak | By | What it is | Needs NX Compat |
|---|---|---|---|
| [Aesthetics](https://github.com/redria7/nextui-aesthetics) | redria7 | Themes | Yes |
| [Fontleroy](https://github.com/ericreinsmidt/nextui-fontleroy) | Eric Reinsmidt | Fonts | To be safe |
| [Shaper](https://github.com/icoreee/nextui-shaper-pak) | icore | The shape of the pill that marks your choice | To be safe |

## Helpers

| Pak | By | What it is | Needs NX Compat |
|---|---|---|---|
| [Cloud Backups](https://github.com/ben16w/minui-cloud-backups) | ben16w | Copies your saves to cloud storage | Yes |
| [Tailscale](https://github.com/ben16w/minui-tailscale) | ben16w | Puts the console on your private network | Yes |
| [Central Scrutinizer](https://github.com/Helaas/nextui-CentralScrutinizer-pak) | Helaas | Looks after the card from a browser on your computer | To be safe |
| [Brick Controller](https://github.com/aaaldo/brick-controller) | Brick Controller contributors | Makes the console a Bluetooth gamepad | To be safe |
| [Moonlight](https://github.com/richieszemeredi/nextui-moonlight-pak) | richieszemeredi | Plays the games of your PC over the network | To be safe |

## Emulators

They come without games, and so does this page. If one of them asks for a BIOS file, you have to bring that yourself too.

| Pak | By | What it plays | Its games go in | Needs NX Compat |
|---|---|---|---|---|
| [GW](https://github.com/pawndev/Game-Watch-NextUI) | Pawndev | Game & Watch | `Roms/Game & Watch (GW)` | No |
| [NEOCD](https://github.com/tsolfan/neocd_libretro-nextui) | TSOLfan | Neo Geo CD | `Roms/Neo Geo CD (NEOCD)` | No |
| [SCUMMVMSA](https://github.com/Helaas/nextui-scummvm-standalone-pak) | Helaas | ScummVM adventures | `Roms/ScummVM (SCUMMVMSA)` | No |
| [VECTREX](https://github.com/evolver79/nextui-vectrex-pak) | evolver79 | Vectrex | `Roms/Vectrex (VECTREX)` | No |

"Yes" means the pak closes at once without NX Compat. "To be safe" means it opens either way, but its program also looks for things at NextUI's address, and something further in may miss them.

## Has it been tried?

All 18 tools and players open on a Brick Pro with NX Redux 2.5.1, tested on 27 December 2026. The four emulators haven't had their turn yet.

The set began with 25. UIPod, ClassicPod and SideB had to go after the day on the console. [The list](compatibility.md#what-a-real-console-said) says why, and they may be fine on NextUI, where they come from.
