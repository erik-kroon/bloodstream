# Bloodstream

A native Mac app in Blood: find a film or a show, press Play, and watch it while it downloads. It also builds and plays on Linux, which is new, and released since 0.1.3 for whoever builds it there.

## How it fits together

| Folder | What it does |
|---|---|
| `core` | Titles, release names, ranking, the library, the settings. Pure |
| `media` | Reads Matroska and MP4, writes fragmented MP4 and playlists, reads subtitles. Takes a television's stream apart as well (`transport`, `reel`, `nal`, `tones`) and cuts it into parts (`broadcast`). Finds where two releases of a film show the same, from their indexes alone (`cuts.blood`, `flow.blood`, `lay.blood`). Pure |
| `sound` | Makes one kind of sound into another: DTS, TrueHD and MP2 into FLAC for this Mac, and nearly all into AAC for a television. On a Mac with macOS's own codecs (`codec.blood`), and on Linux with blood-media's (`blood.blood`). `listen.blood` says how two releases of a film sound beside each other: when, how fast and how loud, and `waves.blood` tries all places at once for it |
| `words` | Hears what is said in a sound and writes it down, with the times it is said: OpenAI's Whisper, in Blood, reading the model file of whisper.cpp. Pure, and fast because of `maths.blood`, which shares rows of sums between the cores. `scripts/listen` fetches what its tests listen to |
| `sources` | Asks add-ons (Stremio's protocol) and keeps their answers. Reads channel lists as well, in `channels.blood`, which answer what an add-on would. `sources/mac` reaches them, with URLSession, and `sources/linux` with libcurl. `sources/line` listens to an address that never ends |
| `renewal` | A newer Bloodstream: asks GitHub every few hours, fetches it, checks that it is ours, and puts it in the place of this one in one step. What only reads and compares is in `news.blood` |
| `engine` | Talks to the torrent engine over a socket. `engine/host` is that engine, BloodTorrent's, in a process of its own |
| `relay` | The server on this Mac that AVPlayer asks: hands on an MP4, and repacks a Matroska file while it plays. For a television it opens a door of its own to the network, in `abroad.blood`, for as long as a film is there. `live.blood` hands out a channel that comes in one piece, which a worker in `app/endless.blood` listens to. `spoken.blood` hands the sound of a part to whoever listens to what is said. `pair.blood` says where two releases of a film show the same |
| `player` | AVFoundation on a Mac (`mac.blood`), libmpv on Linux (`mpv.blood`), and how a film is sent to another place in it: see `course.blood`. On a Mac it can have two releases of a film at once: `duet.blood` says which is seen, and `pair.blood` has macOS do it. `airplay.blood` hands it to an Apple TV. Hands out pictures, which say when it is there |
| `window` | What macOS knows of the windows: full screen, the lights, the layer that the film plays on, and its panels to save and choose a file |
| `wishes` | Media keys, headsets, Control Center, and the app's menu. `wishes/linux` is the same on Linux: D-Bus, written in Blood, for MPRIS, and for a screen that stays on while a film plays |
| `app` | The window. `model` is the state, `update` and `watch` change it, `view/` draws it, `jobs` names the work for others. `made` and `hearing` make subtitles by listening. `light` has a small release beside the good one, for “Faster jumps” |
| `program` | `main`, and nothing else, because lint cannot take it: see its `package.blood` |
| `icon` | What is drawn when Bloodstream is packed: the icon, and how the disk image opens. `scripts/bundle` runs it |
| `tools` | Programs for whoever works on this. `lineup.blood` says how two files lie beside each other, and `lights.blood` for how many titles there is a small release. `tools/stream` plays a torrent as the app does, on a line as slow as you say, and `--light` with a second release, also with `--rough`, `--dies` and `--soon`. With `--people 20 --crowd 1` it comes from a swarm that is not there, the same each time: a change to the engine is tried with that, before and after, since a real swarm is never twice the same. See `crowd.blood`. That looks sixty times a second at what would be on the screen, without a window, and says when nothing is there, or not the right picture: see `eye.blood`. `tools/television` is a Chromecast that is not there, for trying what the engine does with one: nobody casts to a real one without asking whose it is. `tools/renewal` tries a disk image as the next version, in a temporary folder: run it before a release |

`App` is the only state. `App.hear` takes what a person did, `App.land` what a worker brought. Neither waits for anything: what can wait is a `Job`, and what only the main thread can do is an `Order`. `draw` only reads.

How it is used is in `docs/ux.md`: one pick, which arrows and the pointer move and Return presses. `pick.blood` reads it from the window as it was drawn, so whatever can be pressed can be reached, and a new page has nothing to do for it but to name what is likeliest on it in `App.likely`.

## Mac and Linux

There is one app and one program. What only a Mac has stands behind `if std.os.target() is .MacOs`, or after `if !(std.os.target() is .MacOs) { return }`, written out each time: then the compiler leaves it out of the program for Linux, and refuses the build where it is missing. What a person reads or is offered that differs is in `app/here.blood`. `blood build bloodstream.main --dev --emit ir --target aarch64-unknown-linux-gnu -o "$TMPDIR/x.ll"` tells on a Mac whether Linux still builds.

## Commands

```sh
export BLOOD_CACHE_DIR="$TMPDIR/cache-NAME" BLOOD_PKG_CACHE="$TMPDIR/blood-pkgs"   # only in a sandbox that hides /tmp
blood pkg fetch                                         # once in a new checkout
blood test app                                          # one package, while you work
blood build bloodstream.main --dev -o build/bloodstream
build/bloodstream look home home.png                    # any page as a picture. --light, --compact, --small, --point:X,Y. Needs the graphics card
build/bloodstream listen film.mkv                       # what is said in a film or a WAV, as SRT. --english, --language de, --from 600, --model FILE
scripts/listen                                          # what the tests of words listen to, into build/listen
scripts/check                                           # everything, at the end
scripts/linux --install                                 # on Linux: builds it, and puts it into ~/.local
```

A bare `blood check` also checks the program inside the engine's package, which only its own repository can. Name our packages, as `scripts/check` does.

`look` knows: `home home-new home-waiting home-failed films films-years films-all-years search library kept settings settings-kept settings-carry settings-channels film film-kept film-unkeep sources many show show-kept show-waiting finding opening playing captions captions-made cast cast-none on-top casting airplay surround failed episode ending float float-edge float-failed beside intro live watching-live over over-show jumped small-letters large-letters largest-letters small-letters-float largest-letters-float disc disc-menu disc-cast disc-there disc-float small-disc large-disc largest-disc largest-disc-float update update-page update-getting update-failed update-film settings-update settings-update-failed settings-version`. Look at the picture after each change to a view, dark and light, large and `--small`. `--point:X,Y` takes it with the pointer there.

## Rules

- Blood only. No C, Objective-C, Swift or Python in the repository, and shell only in `scripts/`.
- The Blood skill comes first: `~/.claude/skills/blood/SKILL.md`, then `references/language.md` and `references/traps.md`. Bloodshot is the model for style: [its guide](https://github.com/anomalyco/bloodshot/blob/dev/docs/style.md).
- `blood-lint.json` allows nothing. No file over 750 lines, no `util`, no public function with six parameters, no public item in a test.
- Every file begins with a `///` that says what it is for. Comments say why, in short, plain, friendly words.
- What the app says to a person is a sentence they can act on. No jargon: not “torrent”, “seeders” or “HLS” where “source”, “people have it” or nothing does.
- It looks like Blast. Colors come from `Ink`, type from `theme.blood`, and buttons, chips and posters from `parts.blood`. The bright red is only for tiny things. What the keys picked or what matters most burns (`burning` in `dots.blood`), what the pointer is on is only a little lighter (`Lit` in `theme.blood`), words never stand on dots, and icons are 16 by 16 pixels drawn by hand in `pixels.blood`, not SF Symbols.
- Tests say what a user of the code can see.
- What an add-on, a torrent or a file says is untrusted. A reader of bytes has a test with damaged bytes.
- The README says what the app does today. A change that somebody notices changes it in the same commit: what it can do, the keys, and what it plays. What is on `main` and not in the download stands under Install as “Not in the download yet”, which a release takes out. When a page in one of its pictures looks different, `scripts/pictures` takes them anew. The badges under its title are files too, so that no other server has to answer: a release changes the version in `docs/images/badge-release.svg`. It never promises what nobody has tried.
- It is somebody's Mac. Never open a window on it, take the focus, play a sound, or touch files outside the checkout and your own temporary folder. Test with films that belong to everybody or are Creative Commons, such as Blender's.
- Requests to servers never say who asks or what this project is called.

## Traps

- What lies deeper than the rest in a window (`setZPosition:` below 0) goes under the ground that the ui has there too, and nobody sees it. The films lie in a view of their own for that: see `window/plane.blood`.
- Files round their times to thousandths, so the first picture of a scene can come a hair after the place that somebody jumps to. macOS then has none for that place, and never shows one. Every jump goes a hair further: see `HAIR` in `player/course.blood`.
- macOS sends a playing MP4 back to where it began when its pitch algorithm is set, ends the program when `setRate:time:atHostTime:` comes while `automaticallyWaitsToMinimizeStalling` is on, and reads all it can of a plain MP4 whatever it was told of reading ahead. See `player/pair.blood`.
- What is in an `Option` cannot be changed where it is. That is why `App.desk` and `App.watch` are lists of at most one.
- `(try f()) is .Ok(x)` needs the parentheses. `for x in move xs` hands over what is in `xs`.
- A closure that captures goes straight into a call. It cannot be kept in a `let`.
- A `pub fn` that only its own file uses sends `blood lint` through the whole workspace, where it stumbles over the engine's program. Make it `priv`.
- `std.sys.Unix` cannot cross threads. `bloodstream.engine.Sockets` can.
- The sandbox hides the video decoder, macOS's decoders and encoders of sound, the graphics card and sockets, and each looks like a bug: “Cannot Decode”, `Balk`, or a `look` that ends with 1. Run that one command outside it.
