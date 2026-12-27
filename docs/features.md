# What NX Compat can do

First what it does on the console, then what it does on your computer. Every part says whether it has met my Brick Pro yet. The versions and the days are on [the honest list](limits.md#tested-where).

## The paks find their files

NextUI keeps its programs, libraries and fonts in `.system/tg5040`. NX Redux keeps them in `.system`, one step higher. Paks have the NextUI address written into them, so on NX Redux they look into a folder that isn't there.

NX Compat shows seven of NX Redux's folders a second time at the address the paks know. Nothing is copied. It's the same folder with two front doors, and the second one is locked from the inside: a pak can read through it, but it can't change anything.

![Seven rows. On the left the folders in .system/tg5040 where the paks look, on the right the same folders in .system where NX Redux keeps them](media/02-same-files-second-address.png)

Tested on my Brick Pro. Tailscale, Cloud Backups and Aesthetics close without it and open with it.

## The missing files are there

Some paks also want things that NextUI ships and NX Redux doesn't: two small scripts and the BPreplay font. NX Compat adds them where nothing is yet. If NX Redux has a file of that name already, that one stays.

Tested on my Brick Pro. All four files arrived in one piece.

## On and off with one button

Open NX Compat in Tools and it's on. Open it again and it's off. Off takes back the second view, the added files and the lines in the start file. Before it removes a file it compares the fingerprint, and if the file isn't the one it put there, it keeps its hands off.

While it's on, a short report on the card says what's in place. It's written anew at every start, so it always tells you about the last one. This is the one from my Brick Pro:

![The report of NX Compat: it is turned on, seven folders are there a second time and can only be read, four files were added, and the last line says when it was written](media/04-what-it-did-to-the-card.png)

On, off and the report are Tested on my Brick Pro, with a restart after each. That off leaves nothing at all behind is Bench only, on a pretend card.

## An update doesn't undo it

An NX Redux update empties some of the folders before it fills them again. NX Compat's files go with them. At the next start it notices and adds them again. If the update brought a file with the same name, that one belongs to NX Redux from then on, and NX Compat never touches it.

Bench only, on a pretend card. No real update has come along yet.

## Paks that start with the console

Some paks put a script into a folder called `boot.d` and expect it to run at every start, which is what NextUI does. NX Compat does it too. The other calls NextUI makes, before and after a game and around sleep, don't exist in NX Redux. The [list](compatibility.md) names the five paks that miss them.

Bench only, on a pretend card.

## Ask before you copy

`tools/check-pak.py` reads a pak on your computer and says whether it should run on NX Redux. It takes zips, pakz files and folders, as many as you like. It only reads. It never starts anything in the pak.

```bash
python3 tools/check-pak.py ~/Downloads/SomePak.pak.zip
```

There are five answers: should run as it is, should run with NX Compat, should run in part, already built in, and leave it out. Under each answer it says why.

![Four invented paks and the answers they get, each with its reason](media/01-four-paks-four-answers.gif)

Tested on my Mac. It agreed with the list on all 27 paks I compared.

## 155 paks, already sorted

[The list](compatibility.md) has the answer for every pak in NextUI's Pak Store that is made for this console, and for six more. It's a plain table with the reason next to each pak, and GitHub gives it a search box.

21 of them are Tested on my Brick Pro, and the list says how that went. The other 134 are Bench only: I read their files and drew my conclusions.

## A first set, fetched for you

`tools/fetch-paks.sh` downloads [22 paks](starter-set.md) from their authors' release pages. It compares each one with a checksum, unpacks it and lays everything out the way the card wants it, NX Compat included. If a file isn't the one in the list, it stops and says so.

```bash
sh tools/fetch-paks.sh
```

It reads a plain list, so you can cross out what you don't want and add what you do.

Bench only. All 22 files unpack into the right folders and all 22 addresses answer, but I haven't run the whole download in one go.
