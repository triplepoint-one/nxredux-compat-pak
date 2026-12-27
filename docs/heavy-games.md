# Heavy games on the Brick Pro

Most games run on the Brick Pro without any fuss. Then there are the others. I spent a while with those, and here's what got them going, along with a few that nothing could save.

This is about NX Redux, and you don't need NX Compat for any of it. I did it on my Brick Pro with version 2.5.1.

For the Hammer there's [a page like this one](https://github.com/triplepoint-one/nxredux-mobile-extras/blob/main/docs/heavy-games.md) too, with PS2 games on it.

## Where the knobs are

Press Menu on a game in the list and open Emulator Options. What you change there is for that one game, and everything else stays as it was.

If you change things while playing, watch what you pick at the end. Save for game is for this game. Save for console is for every game that console has.

## N64: two ways to draw

NX Redux has two video plugins for the N64, and a new game starts with Rice. Rice is quick and a bit sloppy. Mario Kart 64 and F-1 World Grand Prix don't mind.

If the screen stays black or the picture looks broken, set RDP Plugin to GLideN64 and Native Resolution Factor to 1x, and start the game again. That rescued Doom 64, A Bug's Life and Paper Mario.

GLideN64 is a lot more work for the console, and some games were too much:

| Game | What happened |
|---|---|
| Star Wars: Rogue Squadron | About 50 fps, and the sound breaks up |
| Pokémon Snap, World Driver Championship | Too slow with GLideN64 |
| Supercross 2000 | 2 or 3 fps, with either plugin. That's a photo album |

## PSP: skip a frame

Frameskip leaves out some of the frames so that the game can keep up. It sounds like cheating, and it works.

| Game | What I set | How it went |
|---|---|---|
| Midnight Club 3 | Frameskip 1, Skip GPU Readbacks on, Lower Resolution for Effects on Balanced, Anisotropic Filtering off | From 2 or 3 fps to about 25 to 30 |
| Burnout Legends | Frameskip 1, Anisotropic Filtering off | About 15 to 25 fps, and playable |
| GTA: Vice City Stories | Frameskip 1, Auto Frameskip on | Much better. It was laggy without |
| LocoRoco | Nothing | Smooth as it is |

For Midnight Club 3 I changed all four at once, so don't ask me which one did it.

Leave Frameskip off for a game that keeps up by itself. [NX Redux's own page](https://nxredux.com/handheld/emulators/psp/) says it can halve the frame rate of those.

## One for switching off

If you're playing with GLideN64, quit to the list before you switch the console off. NX Redux 2.5.1 can hang there with a dark screen. It's [already fixed](https://github.com/nx-redux/nx-handheld/pull/430), and the fix came after 2.5.1.

## What was tried where

| Tip | State | Where |
|---|---|---|
| Rice and GLideN64, with the games above | Tested | My Brick Pro, NX Redux 2.5.1, December 2026 |
| Frameskip and the rest, with the four PSP games | Tested | The same. The numbers are what the counter said while I was playing |
| Frameskip 1 for Tekken 6 | Not tested yet | NX Redux measured 78% without it and 99% with it, on a Brick |
| Threaded renderer on, for GLideN64 | Not tested yet | NX Redux says GLideN64 is slower without it |
| The hang when switching off | Not tested yet | From the fix's own description. I took its word for it |

NX Redux is by Mohammad Syuhada ([@mohammadsyuhada](https://github.com/mohammadsyuhada)) and [everybody behind it](https://github.com/nx-redux). The PSP games run on [PPSSPP](https://www.ppsspp.org), the N64 ones on [Mupen64Plus-Next](https://github.com/libretro/mupen64plus-libretro-nx).

The games belong to their makers. None of them are here, and I can't help you find any.
