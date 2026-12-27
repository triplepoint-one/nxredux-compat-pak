<p align="center">
  <picture>
    <source media="(prefers-reduced-motion: reduce)" srcset="docs/media/banner.png">
    <img src="docs/media/banner.gif" alt="NX Compat. Not every pak was made for NX Redux. This one talks them into it." width="100%">
  </picture>
</p>

I'm just another engineer who wanted a quiet evening with a handheld. People have made more than 150 add-ons for mine, called paks, and they made them for NextUI. I run NX Redux, a cousin that keeps its files one drawer higher. So a lot of paks open the usual drawer and find nothing. Some look in the next one, some make do without, and some leave without saying goodbye.

| Version | Runs on | Needs | Licence | State |
|---|---|---|---|---|
| 1.0.0, 28 December 2026 | TrimUI Brick Pro with NX Redux 2.5.1 | A computer that can read the console's SD card | [GPL-3.0](LICENSE) | Tested on a Brick Pro. [What was tested where](docs/limits.md) |

<p align="center">
  <img src="docs/media/01-four-paks-four-answers.gif" alt="A terminal checks four invented paks. One is already built in, one should run with NX Compat, one runs in part and one runs as it is" width="880">
</p>
<p align="center"><em>It asks before the pak gets on the card. Four invented paks, four honest answers.</em></p>

## What it does

**The paks find their files.** NX Compat shows NX Redux's folders a second time, at the address the paks know from NextUI. Of the 155 paks I went through, 66 look for something there, or for one of the small files that come with it.

**Nothing in NX Redux gets overwritten.** The second address can only be read. Two small scripts and a font are added where they're missing, and that's all it brings.

**One press turns it on, the next one turns it off.** Off takes back exactly what it added. It compares fingerprints first, in case somebody else has changed a file since.

| | |
|---|---|
| ![Seven rows. On the left the folders in .system/tg5040 where the paks look, on the right the same folders in .system where NX Redux keeps them](docs/media/02-same-files-second-address.png) | ![A terminal with the last of the checks on the pretend card. Each one is marked ok, and under them it says all passed](docs/media/03-checks-on-a-pretend-card.png) |
| Same files, second address. | 41 checks on a pretend card, before the real one got its turn. |

**It's still there after a restart.** NX Redux runs it again at every start. It's also built to survive an NX Redux update, which empties those folders, but so far only a pretend card has been through one.

**It tells you before you copy anything.** `check-pak.py` reads a pak on your computer and says whether it should run, and what's in the way if it shouldn't.

**All 155 paks are sorted already.** [The list](docs/compatibility.md) says which should run as they are, which should run with NX Compat, and which two to leave where they are. 21 of them have been opened on a real console.

**It fetches a first set for you.** One script downloads [22 paks](docs/starter-set.md) from their authors, checks every file and lays them out the way the card wants them.

Everything it can do, with pictures: [features](docs/features.md).

## Get it running

You need a TrimUI Brick Pro with NX Redux 2.5.1, its SD card, and a computer that can read the card.

1. Copy the whole card to your computer. That's your way back.
2. Download `NX-Compat-1.0.0.zip` from the [releases page](https://github.com/triplepoint-one/nxredux-compat-pak/releases) and unpack it.
3. Put the folder `NX Compat.pak` into `Tools/tg5040` on the card. Make that folder if it isn't there.
4. Put the card back, open Tools on the console and press A on NX Compat. It answers "NX Compat on".
5. Open the pak that never started.

The long version, with updates and how to remove it again: [install](docs/install.md).

## Try these first

| Do this | What comes back |
|---|---|
| On the console, open Tailscale, then NX Compat, then Tailscale again | It closes at once, and after NX Compat it stays open |
| On your computer, run `python3 tools/check-pak.py tests/example-paks/*.pak` | Four invented paks, and a reason for every answer |
| On your computer, run `sh tools/fetch-paks.sh` | A folder with 22 paks, ready to copy. It's a 375 MB download, so put the kettle on |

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

## What it can't do

It isn't every pak's last hope. Nine of the 66 open without it, and I've watched them do it. NX Redux has also put the missing font back for its next version, which should settle 21 more. [The list](docs/compatibility.md#what-they-do-without-nx-compat) says how I know.

It can't cure everything. UIPod gives itself three seconds to start, which isn't enough here, with or without NX Compat.

Five paks want to be called before a game, after a game or around sleep. NX Redux doesn't make those calls, so that part of them stays quiet. [The list](docs/compatibility.md) names them.

"Should run" comes from reading a pak. 134 of the 155 haven't been opened on a console. Whether one has a fault that has nothing to do with folders, or is any fun, you find out yourself.

RetroRead and WiliWili want an old library that isn't in the download. [The install page](docs/install.md#two-paks-need-one-more-thing) shows how to build it in.

The full table of what was tested where: [limits](docs/limits.md).

## What it changes on your console

While it's on, NX Redux's folders show up a second time under `.system/tg5040`. That view is gone at every shutdown and comes back at every start, thanks to three lines in a file called `auto.sh`. Four small files go into NX Redux's folders. A note of what was added and a short report go into `.userdata/tg5040/nx-compat`. It never goes online, and it doesn't touch games, saves or settings. Turn it off and the card is as it was before.

## How it's made

Two shell scripts do the work on the console. Two more scripts and a small Python program stay on your computer. The drawing is in [how it works](docs/how-it-works.md).

Made by Rohan Vimal at [Triple Point](https://triplepoint.one). The code was developed with Claude, who has now read more folder names than anyone should.

## Thanks

These people did the hard parts. I moved a few signposts.

| Who | What for |
|---|---|
| Mohammad Syuhada ([@mohammadsyuhada](https://github.com/mohammadsyuhada)) and everybody behind [NX Redux](https://github.com/nx-redux) | The system all of this runs on |
| [LoveRetro](https://github.com/LoveRetro) and everybody behind [NextUI](https://github.com/LoveRetro/NextUI) | The home of the paks, and the two helper scripts |
| Shaun Inman ([@shauninman](https://github.com/shauninman)) | [MinUI](https://github.com/shauninman/MinUI), where both of them began |
| The authors of the 155 paks | Evenings they could have spent playing. [The list](docs/compatibility.md) has their names |
| George Triantafyllakos | BPreplay, the font many paks write in |
| Alfredo Marco Pradil ([@marcologous](https://github.com/marcologous)) | [Hanken Grotesk](https://github.com/marcologous/hanken-grotesk), the lettering in the banner |

Versions and licences: [third-party notices](THIRD_PARTY_NOTICES.md).

## Small print

It comes as it is, without a warranty of any kind. The licence says it in longer words.

Back up your card first. It changes files that somebody else wrote.

If a pak misbehaves on NX Redux, please don't send the fault to its author. It was made for NextUI, and there it works.

Made by Triple Point. Not affiliated with, endorsed by or sponsored by the companies named here, nor by NX Redux, NextUI or the authors of the paks.

The licence covers the code. The names and logos of the Roe tools and Triple Point aren't part of it.

Mac and macOS are trademarks of Apple Inc., registered in the U.S. and other countries and regions. Windows is a trademark of the Microsoft group of companies. Claude is a trademark of Anthropic, PBC. All other names belong to their owners.

Licensed under [GPL-3.0](LICENSE). Other people's code in here: [third-party notices](THIRD_PARTY_NOTICES.md).
