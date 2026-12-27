<p align="center">
  <picture>
    <source media="(prefers-reduced-motion: reduce)" srcset="docs/media/banner.png">
    <img src="docs/media/banner.gif" alt="NX Compat. Not every pak was made for NX Redux. This one talks them into it." width="100%">
  </picture>
</p>

People have made more than 150 add-ons for this console. They call them paks, and they made them for NextUI. I run NX Redux, where things live in a different drawer. So some paks open the usual drawer, find nothing and leave without a word. Rude, but I get it. NX Compat shows them the right one.

| Version | Runs on | Needs | Licence | State |
|---|---|---|---|---|
| 1.0.0, 28 December 2026 | TrimUI Brick Pro with NX Redux 2.5.1 | A computer that can read its SD card | [GPL-3.0](LICENSE) | Tested on my Brick Pro. [What I tried](docs/limits.md) |

https://github.com/user-attachments/assets/089d8701-9cf9-4532-ab48-7a653fb6d86a

<p align="center">
  <img src="docs/media/01-four-paks-four-answers.gif" alt="A terminal checks four invented paks. One is already built in, one should run with NX Compat, one runs in part and one runs as it is" width="880">
</p>
<p align="center"><em>It has an opinion on every pak before you copy it. These four are made up.</em></p>

## What it does

**Press A once, and the paks find their stuff.** I went through 155 of them, and 66 go looking in NextUI's drawers. With NX Compat on, those drawers are there.

**Your NX Redux stays your NX Redux.** The paks get a second door into its folders. They can look in, and they can't touch anything. All NX Compat brings along is four small files that were missing.

**Press A again and it's gone.** It takes back exactly what it brought.

| | |
|---|---|
| ![Seven rows. On the left the folders in .system/tg5040 where the paks look, on the right the same folders in .system where NX Redux keeps them](docs/media/02-same-files-second-address.png) | ![A terminal with the last of the checks on the pretend card. Each one is marked ok, and under them it says all passed](docs/media/03-checks-on-a-pretend-card.png) |
| Same drawers, two doors. | 41 checks on a pretend card, before the real one got its turn. |

**Turn it on and forget about it.** It's still there after a restart. It should survive an NX Redux update as well, but so far only my pretend card has been through one.

**Not sure about a pak? Ask first.** There's a little checker for your computer. Show it a pak and it says whether that's going to work, and what's in the way if it isn't.

**Or don't bother, I've sorted all 155.** [The list](docs/compatibility.md) says which ones should just run, which ones want NX Compat, and which two to leave where they are. 21 of them I've opened on the real thing.

**Empty Tools menu? Have a starter pack.** One script gets [22 paks](docs/starter-set.md) straight from the people who made them and lays them out, ready for your card.

More of this, with pictures: [features](docs/features.md).

## How we got here

It started with a video. [Why I LOVE NextUI](https://youtu.be/xA9XntRZfr4) by Adin Walls is 38 minutes long, and it got me hooked. Go and watch it, I'll wait.

So I liked [NextUI](https://github.com/LoveRetro/NextUI) first, and for what it is: small, calm, and full of paks by people who clearly don't sleep.

Then came [NX Redux](https://nxredux.com). It grew out of NextUI, it can do more, and it also runs on my other handheld, the one with Android. Same look and same feel on both, and [Device Sync](https://nxredux.com/handheld/apps/device-sync/) can carry your saves from one to the other. That's why I picked it.

It left one gap. The paks were made for NextUI's folders, and some of them stayed shut. Doing without them was one way out. This is the other. Now nothing feels missing, and that was the whole idea.

What the other handheld was missing is [a story of its own](https://github.com/triplepoint-one/nxredux-mobile-extras#how-we-got-here), with more apps in it.

## Get it running

No cable and no commands. You need the console's SD card and a computer that can read it.

1. Copy the whole card to your computer first. Boring, I know. Do it anyway.
2. Download `NX-Compat-1.0.0.zip` from the [releases page](https://github.com/triplepoint-one/nxredux-compat-pak/releases) and unpack it.
3. Put the folder `NX Compat.pak` into `Tools/tg5040` on the card. If there's no such folder, make one.
4. Card back in, console on, open Tools and press A on NX Compat. It says "NX Compat on".
5. Open the pak that never wanted to start. Say hello from me.

The slow version, also with how to check the download and how to undo it all: [install](docs/install.md).

Got a game that crawls? That's not a pak problem, but I've been there. [What helped on mine](docs/heavy-games.md).

## Try these first

| Do this | What you get |
|---|---|
| Open Tailscale, then NX Compat, then Tailscale again | The first time it slams the door. The second time it stays |
| On your computer, run `python3 tools/check-pak.py tests/example-paks/*.pak` | Four invented paks and four straight answers |
| On your computer, run `sh tools/fetch-paks.sh` | The starter pack. It's a 375 MB download, so put the kettle on |

The two for the computer live in this repository, so download it first. The green Code button does that.

## The numbers

Of the 155 paks, 66 should run with NX Compat and 63 never needed any help. 19 are built into NX Redux already, five run in part, and two are better left at home. I counted twice. [The careful version](docs/how-it-works.md#the-numbers) says how.

## What it can't do

**It can't save everybody.** UIPod gives itself three seconds to start, and on NX Redux that's never enough, NX Compat or no NX Compat.

**"Should run" is an educated guess.** I read what's inside every pak, but 134 of the 155 haven't been opened on a console yet. Whether one is any fun, you'll have to find out.

**Some paks didn't need me at all.** Nine of the 66 open without it. The next NX Redux also brings back a font that went missing, and that should sort out 21 more. I'm happy for them.

**Five paks stay a little quiet.** They're waiting for a tap on the shoulder before a game, after a game or around bedtime, and NX Redux doesn't tap. [The list](docs/compatibility.md) names them.

**RetroRead and WiliWili want one more file.** It's old enough that I'd rather not hand it out. [Here's how to add it](docs/install.md#two-paks-need-one-more-thing).

What I tried on the real thing, and what I didn't: [the honest list](docs/limits.md).

## What it changes on your console

A second door to NX Redux's folders, four small files, and a note on the card that says what's going on. It never goes online, and it keeps its hands off your games, your saves and your settings. Turn it off and the card is as it was before. For the names of everything it touches, see [how it works](docs/how-it-works.md#what-it-changes-on-the-card).

## How it's made

Two small scripts on the console, and a few more for your computer. The drawing, for people who like drawings, is in [how it works](docs/how-it-works.md).

Made by Rohan Vimal at [Triple Point](https://triplepoint.one). The code was developed with Claude, who has now read more folder names than anyone should.

## Thanks

These people did the hard parts. I moved a few signposts.

| Who | What for |
|---|---|
| Mohammad Syuhada ([@mohammadsyuhada](https://github.com/mohammadsyuhada)) and everybody behind [NX Redux](https://github.com/nx-redux) | The system all of this runs on |
| [LoveRetro](https://github.com/LoveRetro) and everybody behind [NextUI](https://github.com/LoveRetro/NextUI) | The home of the paks, and two of the four small files |
| Shaun Inman ([@shauninman](https://github.com/shauninman)) | [MinUI](https://github.com/shauninman/MinUI), where both of them began |
| Adin Walls ([@adinwalls](https://github.com/adinwalls)) on [YouTube](https://www.youtube.com/@adinwalls) | [The video](https://youtu.be/xA9XntRZfr4) that got me hooked. Not to blame for anything that came after |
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
