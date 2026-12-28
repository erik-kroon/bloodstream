<div align="center">

<img src="docs/images/icon.png" width="96" height="96" alt="The Bloodstream icon: a Play triangle of square dots in the middle of a black rounded square, light on its left and red toward its tip">

# Bloodstream

**Find a film or a show, press Play, and watch it while it comes in.**

A native Mac app that looks like the services you know, with no browser inside and no account to make.<br>
The download is 4.8 MB.

<a href="https://github.com/erik-kroon/bloodstream/releases/latest"><img src="docs/images/download.svg" width="280" height="48" alt="Download for Mac"></a>

<a href="https://github.com/erik-kroon/bloodstream/releases/latest"><img src="docs/images/badge-release.svg" height="20" alt="The latest release"></a>
<a href="#mac"><img src="docs/images/badge-macos.svg" height="20" alt="macOS 15 or later, on Apple silicon"></a>
<a href="#linux"><img src="docs/images/badge-linux.svg" height="20" alt="Linux: a first version"></a>
<a href="https://blood-lang.org"><img src="docs/images/badge-blood.svg" height="20" alt="Made in Blood"></a>
<a href="LICENSE"><img src="docs/images/badge-license.svg" height="20" alt="MIT license"></a>

[Features](#features) · [Keys](#keys) · [What it plays](#what-it-plays) · [Where films come from](#where-films-come-from) · [Privacy](#what-leaves-your-computer)

<img src="docs/images/search.png" width="800" alt="Searching in Bloodstream: the word “night” is typed, the best result stands in a red card at the top, and posters of films fill the page below">

</div>

## Install

### Mac

**[Download Bloodstream](https://github.com/erik-kroon/bloodstream/releases/latest)**, open the disk image, and drag Bloodstream to Applications. You need a Mac with Apple silicon and macOS 15 or later. It is signed by Drastic AB and checked by Apple, so it opens like any other app.

The first time it looks for televisions, macOS may ask whether Bloodstream may find devices on your network. Say yes if you want to send films to one. You can change your mind in **System Settings › Privacy & Security › Local Network**.

### Not in the download yet

This page describes the newest code. The download is version 0.1.7, and this came after it. To have it now, build it yourself.

- **A quick search from any app,** on a Mac.
- **The window with a film stays over your other apps,** if you choose that with a right click on the film or in Settings.
- **A film goes on by itself after the network was away,** where it was, also when you changed to another one.
- **Films through your VPN only,** if you choose that in Settings. While it is off, nothing is fetched.

### Linux

This is a first version, and you build it yourself. You need [Blood](https://blood-lang.org) 0.0.25. The script names whatever else is missing, and puts Bloodstream into the menu of your desktop.

```sh
git clone https://github.com/erik-kroon/bloodstream.git
cd bloodstream
scripts/linux --install
```

It finds, plays and keeps your films and shows as on a Mac, and plays more kinds of files. It sends films to a Chromecast too, which has been tried with a stand-in, and not with a real television yet. If your television does not get the film, a firewall is in the way: `sudo ufw allow 47810/tcp` lets it in, on Omarchy for one. There is no AirPlay. It tells your desktop what plays, once it plays, by MPRIS, so the media keys, the desktop’s own controls and `playerctl` reach the film, and their Stop closes it. It keeps the screen on while one plays. That was tried with `playerctl` on Ubuntu 24.04 (x86_64, X11, lavapipe), against a screen saver and against GNOME’s session, and on Debian 13 (arm64). **It was tried on Debian 13 in a virtual machine, on Wayland and X11, without sound, and on Ubuntu 24.04 on X11.** If you run it on one, please [tell how it went](https://github.com/erik-kroon/bloodstream/issues/new?template=tried.yml).

### Build it yourself on a Mac

This takes about a minute. You need Apple’s command line tools (`xcode-select --install`) and [Blood](https://blood-lang.org) 0.0.25.

```sh
git clone https://github.com/erik-kroon/bloodstream.git
cd bloodstream
scripts/bundle --install
```

Without `--install`, the app is left in `build/Bloodstream.app` for you to try. `scripts/bundle --help` tells what else it can do.

## Your first film

1. **Type its name.** There is no field to go to first: letters search, on any page.
2. **Press Return** to read about it, or **Command-Return** to play it right away.
3. **Watch.** Bloodstream finds a source and plays as soon as it has enough. The rest comes in meanwhile, and you can skip to a part that is not here yet.

One thing before that: Bloodstream has no films of its own. It comes with a few add-ons, and the largest one for sources is off until you turn it on in **Settings**. [Where films come from](#where-films-come-from) tells why.

## Features

### Finding something

<p align="center">
<img src="docs/images/home.png" width="49%" alt="The home page: the film you were watching in large, with how much is left and a button to go on">
<img src="docs/images/sources.png" width="49%" alt="Choosing a source: four of them with their picture, size and how many people have it, the best one lit">
</p>

- **Go on where you stopped.** Home begins with what you were in the middle of, and says how much is left. Return goes on with it.
- **Browse** what is popular in films and shows, by list and by genre. The page of a title says what it is about and who made it, and shows more like it.
- **The best source, picked for you.** In the quality and the language you chose, Bloodstream takes a file of a sensible size that many people have: some 3 to 5 GB for a film of two hours in 1080p, and 1 to 2 GB for an episode of 45 minutes, or less in H.265. Would you rather have small files, or the best picture that your connection carries? Choose it in **Settings**. How fast your connection is, it learns from the films you watch.
- **Or pick it yourself.** Every source says in plain words what you get: the picture, the size, and how many people have it. You can narrow them to a quality or a language.
- **Change the quality while you watch.** Press Q or the HD button, and the film goes on from the same place. If the other quality does not play, you are back where you were.
- **A source that does not play is no dead end.** The next one is tried by itself. So it is with a fake that is only a still picture as long as the film.
- **The same source the next time.** A film or an episode goes on from the source it played from last, or that you picked for it, also when another one is better. Pick one for an episode, and the next episode comes from the same people’s release, if they have one.

### Watching

<p align="center">
<img src="docs/images/intro.png" width="49%" alt="The beginning of an episode, with an offer in the corner to skip the intro">
<img src="docs/images/captions.png" width="49%" alt="The menu over a film: subtitles from the film and from add-ons on the left, with a second language and four sizes under them, and the sounds of the film with their kinds on the right">
</p>

- **Jump anywhere.** The picture follows while you hold the bar. A part that is not here yet begins once two seconds of it are.
- **Undo a jump.** Command-Z goes back to where a far one began.
- **Chapters** show on the bar with their names.
- **Skip the intro or the recap** of an episode with Return. Where the file does not say where it is, a list that people make together does, for some 3,900 shows. Or have intros, recaps and credits skipped **by themselves:** choose that in **Settings**. Command-Z goes back when it was wrong.
- **Subtitles** come from inside the film or from OpenSubtitles, and yours is on by itself. Those of a Blu-ray or a DVD, which are pictures, show too. Early or late? `[` and `]` move them by a quarter of a second.
- **Two subtitles at once,** for whoever reads two languages or learns one: choose **Second subtitles** in their menu, or once for all films in **Settings**. The second stand under the first, a little smaller. Shift with `[` and `]` moves them by themselves.
- **Subtitles as large as you like:** four sizes, in their menu and in **Settings**.
- **None in your language?** Bloodstream can make them: choose **Make subtitles** or **Make them in English** in the menu. It listens to the film on your computer, a minute or so ahead of you, and keeps what it wrote for the next time. It is quick, but not perfect: words can be wrong, and music can come out as words.
- **Sound.** Choose the language, and see what sort each one is, such as Dolby Digital or TrueHD. When only another source has it in your language, that one is in the same list.
- **The same from every source:** what is inside a file, inside an address, or in files that a source brings along is in one menu, in the small window too.
- **Full screen, media keys, headphones and Control Center** work as you expect them to.

### Shows, one after another

<p align="center">
<img src="docs/images/show.png" width="49%" alt="The page of a show: its poster, what it is about, a button to go on with the episode you were in, and its seasons and episodes">
<img src="docs/images/film.png" width="49%" alt="The end of an episode, with subtitles, the controls at the bottom, and a card that offers the next episode">
</p>

- **A new episode is out?** Home says so, and plays it with one press. A show whose next episode is not out yet says when it comes.
- **The next episode** is offered when the credits begin, and starts by itself when this one is over. Press X to say no, or turn that off in **Settings**.
- **It learns when the credits begin** in each show, from chapters, from the last words that are spoken, and from when you went on the last time.
- **It is ready in time.** The beginning of the next episode is fetched before this one ends.
- **After three episodes** that nobody touched, it asks whether you are still there.
- **Your choices stay with the show:** which subtitles, or none.
- **Done with a show?** Press **Stop following** on its page, and it leaves Continue Watching until you play it again.

### A small window

<p align="center">
<img src="docs/images/float.png" width="60%" alt="A film in the small window, with Play, ten seconds each way, the subtitles, the way back and Close on it, and what they say">
</p>

Press **P**, and the film floats over all your apps, in every space, while you look for the next one or do something else. Drag it anywhere, and size it by any edge or corner. It has its subtitles, their menu and its own controls, and comes back to the same place the next day. You can close the large window, and the film plays on.

Or let **the whole window stay on top** of your other apps, as large as it is and with all its controls. Right-click the film on a Mac, and choose **While it plays**, which lets go when you pause, or **While it is open**. **Settings** have the same choice.

### A quick search, from any app

On a Mac, turn on **Search from any app** in **Settings**. From then on, **Option-Shift-Space** brings a small search bar over whatever you are doing. Type, press Return, and it plays.

- **Whatever you remember of it will do:** the name of a film, a show or an episode, who is in it, a year, `tom hanks 1994`, `breaking bad s5e14` or `breaking bad season 5 episode 14`. A wrong letter is no trouble, and neither are accents.
- **Half seen? It goes on where you stopped,** in the quality you chose in **Settings**. A show goes on with its next episode, or begins with its first, and the ones after that stand under it. Before you type, the bar shows what you were in the middle of.
- **Command-Return** opens the page instead, and Escape puts the bar away.
- **It answers from your computer.** Bloodstream gathers the lists of your add-ons, whichever ones you have, and looks in those while you type. The first time that takes a while, since it asks slowly and leaves an add-on alone that has had enough. What only an add-on can find comes in a moment later, a show with its episodes.
- **Other keys?** Press the button beside **Keys** in **Settings**, and then the ones you want.
- **It is there without the window.** Close Bloodstream’s window, and it stays in the menu bar and waits. You can take it out of the menu bar, or have it open when you log in.

### On your television

<p align="center">
<img src="docs/images/cast.png" width="49%" alt="Choosing a television over a film: the one in the living room, one in the bedroom that is in use, and the way to Apple TV and AirPlay">
<img src="docs/images/casting.png" width="49%" alt="A film that plays on the television in the living room, with a button to watch it here again">
</p>

Press **T** to send a film to a **Chromecast, a television with Google TV, an Apple TV, or a television with AirPlay**. The last two you choose in Apple’s own list, which the last row opens. It goes on there from where it was, also while it is still coming in, and comes back to where it is there.

- **The subtitles and the sound that are on go along,** and you change them from here. Subtitles that are pictures cannot go there: it gets text in the same language, if there is any.
- **Surround sound:** Dolby Digital and Dolby Digital Plus go to the television as they are, where it takes them, and in stereo where it does not. Everything else arrives in stereo.
- **The volume is the television’s own.** Your Mac’s stays as it was.
- **The next episode follows there,** and your Mac stays awake for it.
- **When it does not work, it says why,** and the film is here again.

This is new. A film has played on one Chromecast so far, and with AirPlay on one Samsung television and one Apple TV HD. The rest was tried with a stand-in. **That Apple TV, which is from 2015, played H.264 and did not start a film in H.265.** If yours does the same, pick a source that says H.264. Please [tell how it goes](https://github.com/erik-kroon/bloodstream/issues/new?template=tried.yml) with yours. The television has to be on, and in the same network. A film in AV1, or with sound in MP3, cannot go there. Surround sound was only tried with a stand-in: if you hear nothing, choose **In stereo** in the menu for the sound.

### Your library

- **Save** a film or a show for later, and see all that you watched, with how much is left of each.
- **Mark as seen,** or not seen, whole films or single episodes.
- **Filter and sort** by films or shows, seen or not, name, year and rating.
- **Take it along.** Settings save a copy into one file, and bring one in on another computer. The two are joined, and nothing that is there is lost. The file has the addresses of your add-ons in it, so keep it to yourself.

### For a trip

Press **Keep** on a film or an episode, and all of it comes to your computer while Bloodstream is open, also when you watch nothing. It then plays without a network, from where you were, with its subtitles. What you keep is never tidied away, and does not count toward the room for films. **Let it go** deletes it. What you watch always comes first, and 5 GB of your disk stay free.

### Through a VPN only

Turn your VPN on, open **Settings**, and choose it under **VPN**. From then on, what comes from other people comes through that VPN only. When it goes off, fetching stops and never goes on over your usual connection. The film says what it waits for, and goes on by itself once the VPN is back.

- **It shows by its address** on a Mac, such as `10.2.0.2`, since macOS gives it another name each time, and by its name on Linux, such as `wg0`. If yours gets another address each time, choose it again when it does.
- **It has to lead to the internet.** Tailscale does that only with an exit node.
- **Only what comes from other people goes that way.** Add-ons, films from a web address, and your television use your usual connection. So does the question where a server is that knows who has a film, but not what is asked there.
- **Nobody can call you through it,** so films can begin slower, and to watch together, your friend has to be the one who can be reached.

This is new. It was tried on Linux with a tunnel that was taken away in the middle of a film, and on a Mac only with its usual connections. Please [tell how it goes](https://github.com/erik-kroon/bloodstream/issues/new?template=tried.yml) with your VPN.

### Live channels

Do you have a channel list, a file that ends with `.m3u` or `.m3u8`? Paste its address into **Settings**, under Add-ons, or where the file is on your computer. In Finder, Option-Command-C copies that. Its channels then show under **Live**, by group, and in the search. Press one, and it plays.

- **An address has to begin with `https://`,** since a list often has your password in it. If yours begins with `http://`, save the list as a file.
- **A list is asked for again** after six hours at the earliest. One from a file is read anew each time.
- **Both kinds of channels play:** those that come in parts (HLS), and those that are one endless stream (MPEG-TS), with a picture in H.264 or H.265, and AAC, Dolby Digital or MP2 to hear. When such a stream breaks off, Bloodstream connects again and goes on. Pause it for a moment, and it goes on where it was.
- **Not on a Mac:** channels in MPEG-2, as older television has them, and those that are locked.

This is new. It was tried with test channels from Apple and Mux, with a server that wants to be asked in a certain way, and with a list of 11,000 channels, of which none was played. The endless kind was tried with a public one from Apple in 1080p, and with streams made for the test, in H.264 and H.265, that broke off, were moved and began anew. MP2 was only tried with silence, and pictures in halves (1080i) only in parts of the program. On Linux nobody has tried it. Please [tell how it goes](https://github.com/erik-kroon/bloodstream/issues/new?template=tried.yml) with your list.

### Small comforts

- **Everything works without a mouse.** Arrows go to the nearest thing, Return presses it, Escape goes back. The line at the bottom always says what is picked and what the keys do to it.
- **Back leads to exactly where you were:** the same page, the same place, the same pick.
- **Nothing moves by itself,** and keys take effect at once.
- **Dark or light,** with more or fewer posters on each row.
- **Films tidy up after themselves.** They stay within the room you give them, 20 GB to begin with, and the oldest go first.
- **No network?** What the add-ons said before is still there. A film that stands still says why, and goes on where it was a moment after the network is back, also when it is another one. You press nothing.
- **Updates with one press.** When a new version is out, Home says so. Nothing changes until you press **Update**, and never during a film. **Look now** in **Settings** asks at once. On Linux, the button leads to the page of the new version.
- **Watch in IINA, VLC or mpv** instead, if you like one of them better.
- **Live channels and events,** from an add-on that has them, or from a channel list of your own. Bloodstream brings none.

### Together with a friend

Press **W** while a film plays, or the two people among its buttons, and an invite is copied. Your friend pastes it into the search, and the same film opens for them where yours is. From then on, when either of you plays, pauses or jumps, the other's film does the same, and a film that falls behind catches up, unless it waits for more of itself.

- **No account and no server.** You both fetch the film from the same group of people, so you are connected to each other already. What you do with the film goes over that connection, encrypted with a secret that is in the invite. The others who fetch the film can see that you watch with somebody, and not what you do. So send the invite only to whom you want there.
- **Not every source can.** One that comes from a web address has no such group, and a private torrent stays among those its tracker knows. Pick another source with S.
- **Each episode anew.** When the next one begins, you no longer watch together, and one of you sends another invite.
- **One of you has to be reachable.** Inside the same home that works by itself. Across the internet it works when the router of one of you lets people in, as it has to for the film to come in fast anyway.

This is new, and was tried with two copies on one computer. Please [tell how it goes](https://github.com/erik-kroon/bloodstream/issues/new?template=tried.yml) between two homes.

## Keys

| On the pages | |
|---|---|
| Letters | Search |
| Arrows, Return, Escape | Go to something, press it, go back |
| Command-Return | Play a poster right away, or choose the source of a title or an episode |
| Command-1 to 4 | Home, Films, Shows, Library |
| Command-S, Command-E | Save it, or mark it as seen |
| Command-, | Settings |
| Option-Shift-Space, in any app | The quick search, on a Mac, once it is on in Settings |

| While a film plays | |
|---|---|
| Space | Play and pause |
| Left and Right | 10 seconds. With Shift a minute, with Option a chapter |
| 0 to 9 | To that tenth of the film |
| Command-Z | Back to where a far jump began |
| Up and Down, M | Louder and quieter, mute |
| C | Subtitles on and off |
| `[` and `]` | Subtitles sooner or later, and with Shift the second ones |
| F, P, T | Full screen, small window, television |
| N, Shift-N | The next episode, and the one before |
| Q | The quality, when there is another one |
| S | Other sources |
| W | Watch together: copy an invite |

On Linux, Ctrl takes the place of Command. The rest of the keys, and why each page works as it does, is in [docs/ux.md](docs/ux.md).

## What it plays

| On a Mac | Plays | Does not play |
|---|---|---|
| Picture | H.264, H.265 (HEVC), AV1, HDR10 and HLG | VP9, XviD and DivX, Dolby Vision with no picture for other screens |
| Sound | AAC, Dolby Digital, Dolby Digital Plus, DTS, Dolby TrueHD, Opus, FLAC, MP3, MP2 | Vorbis |
| Subtitles | SRT, WebVTT and ASS files, text inside a film (ASS and SSA as plain text), and the pictures of a Blu-ray or a DVD in an MKV | Pictures from television broadcasts (DVB) |
| Subtitles it makes | Of an MKV or WebM with AAC, Dolby Digital, Dolby Digital Plus, DTS, Dolby TrueHD, Opus or MP3 sound | Of an MP4 that plays as it is, of FLAC or Vorbis sound, and on a television |
| File | MP4, M4V, MOV, MKV, WebM | AVI, WMV, MPEG and TS files, disc images |

- An MP4 plays as it is. An MKV is repacked while it plays, which takes nothing away from it.
- macOS does not play DTS, Dolby TrueHD and MP2 in a film. Bloodstream reads them itself, and hands them on as FLAC.
- AV1 needs a Mac that decodes it: one with an M3 chip or later.

**Not tried yet:** MP2 from a real recording, DTS and Dolby TrueHD from a disc, since they were tried only with 5.1 sound made for the test, films in IINA, VLC or mpv, AV1 on an M1 or M2, and a film kept from a slow source. Subtitles that it makes were tried with one film, Sintel, whose sound is Dolby Digital in 5.1: as it came in, with jumps, and from the disk. Not yet with the other sounds. If one of these does not work for you, please [say so](https://github.com/erik-kroon/bloodstream/issues/new?template=problem.yml).

## Where films come from

Bloodstream does not have films of its own. It asks add-ons: small web services that speak the protocol of [Stremio](https://www.stremio.com), and tell of titles, of sources, or of subtitles. It comes with four:

| Add-on | What for |
|---|---|
| **Cinemeta** | What is popular, and who is in what. It has no films |
| **Torrentio** | Sources. **Off until you turn it on in Settings** |
| **Public Domain Movies** | Films whose copyright has run out, which belong to everybody |
| **OpenSubtitles** | Subtitles |

Torrentio is a separate service that lists what other people share. Bloodstream does not run it and does not check what it lists, and much of that is under copyright. **Watch only what you have the right to watch where you live.**

In **Settings** you can turn each of them on or off, remove it, or add another one by pasting its address.

Sources are torrents. While you watch, Bloodstream fetches the film from the other people who have it, piece by piece, in the order you need, and shares the pieces it has with them.

## What leaves your computer

Bloodstream has no account and no tracking. Your library, your settings and what you have watched stay on your computer. This is all that leaves it:

- **To the add-ons that are on:** what you search for, the id of each title whose page you open, and the ids of the shows you follow, at most 30 of them and each at most twice a day, to know of new episodes. That is how they know what to answer. With the quick search on, they are also asked for their lists once a week, and for the episodes of the shows in your library and of the 60 at the top of a list, and they get what you type there once you stop for a moment, and are asked for the episodes of up to three shows that go by that name.
- **To the other people who have a film,** while it is fetched: your IP address, and the pieces of the film that you have. Anyone in that group can see the address. Use a VPN if you do not want that, and choose it in **Settings**, so that nothing is fetched while it is off.
- **To Hugging Face,** the first time you make subtitles: Bloodstream fetches what it listens with from there, once, 78 MB. What it hears stays on your computer.
- **To a friend you watch with,** if you send an invite: the film, your address in your home network, and whether you play, pause or jump, and where. It is encrypted. The others who fetch the film can only see that you watch with somebody.
- **To your television,** if you send a film to one. Your Mac opens a door for it to that one film, at a secret address, and shuts it when the film is over there.
- **To a channel list and its channels,** if you add one: the server of the list is asked for the whole list, and that of a channel hears that you watch it. macOS tells it the version of your system and your language as well. The pictures of the channels come from wherever the list says. Channels whose address begins with `http://` are not encrypted, so others on the way can see which one it is.
- **To IntroDB,** when you watch a show, and no more than once a week: the whole list of where intros and credits are is fetched, so nobody hears which show it is for. **Never** under “Skip intros and credits” in **Settings** turns that off.
- **To GitHub,** when you open Bloodstream, and every few hours while it is open: the question whether there is a new version, without saying who asks. You can turn that off in **Settings**.

The add-ons are asked over an encrypted connection, without cookies, and are not told who you are, which languages you use, or which app asks.

### Where files are kept on a Mac

- **Films** that are being watched, and those you keep: `~/Library/Caches/Bloodstream/films`. A program that empties the caches deletes them too.
- **What the kept films need to play without a network:** `~/Library/Application Support/Bloodstream/kept`
- **What the add-ons answered:** `~/Library/Caches/Bloodstream/answers`
- **What the quick search looks in:** `~/Library/Caches/Bloodstream/catalog.json`
- **The list of intros and credits:** `~/Library/Caches/Bloodstream/intros.csv.gz`
- **The last answer about new versions:** `~/Library/Caches/Bloodstream/renewal`
- **Subtitles it made, and what it listens with:** `~/Library/Caches/Bloodstream/listening`
- **Your library and settings:** `~/Library/Application Support/Bloodstream`

To remove Bloodstream completely, move it to the Bin, along with those folders.

## How it is made

Bloodstream is one program in Blood. When it starts, it starts itself a second time as the torrent engine, in a process of its own, so that if the engine ever falls, the film goes on from the same place once it is back.

The player is macOS’s own, AVFoundation, and on Linux it is mpv. Between the engine and the player, a small server on your computer hands over the film. On a Mac it repacks an MKV on the way, and makes a sound that the player or the television does not take into one that it does.

```sh
blood test app                               # one package, while you work
build/bloodstream look home home.png         # any page as a picture, without a window
build/bloodstream listen film.mkv --english  # what is said in a film or a WAV file, as subtitles in English
scripts/check                                # everything, before a change is done
scripts/pictures                             # the pictures on this page, taken anew
```

[AGENTS.md](AGENTS.md) tells how the code fits together, and the rules it keeps.

## Built on

- [BloodTorrent](https://github.com/Illyism/bloodtorrent), the torrent engine, by Ilias Ism. MIT license. Until [a change for faster skipping](https://github.com/Illyism/bloodtorrent/pull/1) and those for televisions and Linux are in it, Bloodstream uses [a copy that has them](https://github.com/erik-kroon/bloodtorrent/tree/cast-address).
- [Blood](https://github.com/anomalyco/blood) and its packages: `ui` for the window, `image` for the posters and the icon, and `flac`. MIT license.
- [mackit](https://github.com/erik-kroon/mackit), for talking to macOS. MIT license.
- [blood-media](https://github.com/mweinbach/blood-media), which reads DTS, Dolby TrueHD and MP2, and changes how fast a sound goes.
- [Whisper](https://github.com/openai/whisper), by OpenAI, which hears what is said. Bloodstream does what it does in Blood, in `words`, with its weights as [whisper.cpp](https://github.com/ggml-org/whisper.cpp) keeps them, and decodes as whisper.cpp does. Both under the MIT license.
- Two tables of numbers for DTS from [FFmpeg](https://ffmpeg.org), under the LGPL 2.1 or later: [licenses/FFmpeg.txt](licenses/FFmpeg.txt) says which.
- On Linux, [mpv](https://mpv.io) and [libcurl](https://curl.se), as your system has them.
- The list of intros and credits that people make together at [IntroDB](https://introdb.app). Contains data from IntroDB (introdb.app), available under the [ODbL](https://opendatacommons.org/licenses/odbl/1-0/).
- The add-ons above, which are services of their own, with their own terms.

Bloodstream is not made by, or connected with, Stremio, OpenSubtitles or any film studio.

## License

[MIT](LICENSE). That is for Bloodstream itself, not for the films, or for what the add-ons say. The licenses of what it is built on are in [licenses](licenses), and in the app.
