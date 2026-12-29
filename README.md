# homebrew-oxiguitar

Homebrew tap for OxiGuitar and its plugins

Part of [OxiGuitar](https://github.com/mateusrdp/oxiguitar), a free, open-source
guitar tablature and score viewer, editor and player for Windows, macOS and
Linux.

## Installing

In Terminal, with [Homebrew](https://brew.sh) installed:

```sh
brew tap mateusrdp/oxiguitar
brew trust mateusrdp/oxiguitar
brew install --cask oxiguitar
```

Homebrew asks you to trust any tap that isn't its own before it loads
anything from it. Trust the whole tap, as above: trusting only `oxiguitar`
isn't enough, because it brings plugins from the same tap.

The first time you open OxiGuitar, macOS stops it because it isn't notarized
(the project doesn't pay Apple for that). Allow it in **System Settings →
Privacy & Security → Open Anyway**.

`brew upgrade` keeps OxiGuitar and its plugins up to date, and
`brew uninstall --cask` followed by the names removes them.

### Plugins

`oxiguitar` brings the plugins it needs to open Guitar Pro files and play them:
`oxiguitar-guitarpro`, `oxiguitar-midi` and `oxiguitar-coreaudio`. The others
are installed the same way, for example:

```sh
brew install --cask oxiguitar-nam oxiguitar-eq oxiguitar-export
```

| Cask | What it does |
| --- | --- |
| `oxiguitar-abc` | Opens and saves ABC notation (.abc), and copies bars and beats as ABC. |
| `oxiguitar-ai` | A chat with a language model that reads and writes the score. |
| `oxiguitar-alphatex` | Opens and saves alphaTex files (.atex), and copies bars as alphaTex. |
| `oxiguitar-clips` | Plays audio files along with the score. |
| `oxiguitar-eq` | A three-band or ten-band equalizer on any track. |
| `oxiguitar-export` | Exports audio as WAV, FLAC, MP3 or Opus. |
| `oxiguitar-midi-file` | Opens and saves Standard MIDI Files. |
| `oxiguitar-musicxml` | Opens and saves MusicXML. |
| `oxiguitar-nam` | Amp models and cabinets on guitar and bass tracks. |
| `oxiguitar-picking` | Plays notes as they are picked: down or up, with a pick or the fingers. |
| `oxiguitar-plugin-manager` | Lists, updates and removes plugin files. Use `brew` for what you installed with `brew`. |
| `oxiguitar-powertab` | Opens and saves Power Tab Editor files (.ptb). |
| `oxiguitar-tabit` | Opens and saves TabIt files (.tbt). |
| `oxiguitar-temperament` | Plays fretted tracks with a real guitar's tuning quirks. |
| `oxiguitar-tuxguitar` | Opens and saves TuxGuitar 2 files. |
| `oxiguitar-vibrato` | Gives each vibrato its own depth, speed and randomness, and plays it. |
| `oxiguitar-volume` | A volume pedal on every track: fades and swells drawn on each beat. |
| `oxiguitar-wah` | Writes and plays wah-wah marks. |

If you installed a plugin with its `.pkg` before, delete its file from
`~/Library/Application Support/OxiGuitar/plugins` so that Homebrew's copy is
the only one.

### Intel Macs

The casks work on Intel and Apple silicon, but Homebrew itself no longer
supports Intel Macs and stops running on them in September 2027. On an Intel
Mac, the `.dmg` and `.pkg` installers from each project's releases page are the
safer choice.

## How it works

Each project has one cask with the name of its repository. It takes the macOS
file of the project's release, checks it against its SHA-256, and puts the
plugin in `~/Library/Application Support/OxiGuitar/plugins`, without the
quarantine mark the download leaves on it.

When a release of OxiGuitar or a plugin is published, its publish workflow
sends the event `plugin-published` here. The workflow
[`update.yml`](.github/workflows/update.yml) then runs
[`scripts/update-casks.sh`](scripts/update-casks.sh), which sets the version and
SHA-256 of every cask to its latest release, and opens one pull request.
Merging it updates the tap. The workflow can also be run by hand. It needs the
secret `PACKAGES_TOKEN`, a token of the maintainer's with contents and
pull-request write access to this repository (a pull request made with the
built-in token starts no CI and can't be merged).

CI checks every cask with Homebrew's own style and audit. When asked, it also
installs them all on macOS, checks that no plugin is quarantined or forgotten
by its cask, and uninstalls them: give the pull request the label `test-macos`,
or run the CI workflow by hand.

To add a plugin, copy the cask of another one, change its names and
description, and run `scripts/update-casks.sh`.

## Licence

GPL-3.0-or-later. See LICENSE.
Contributions are welcome under the same terms; see
[CONTRIBUTING.md](CONTRIBUTING.md).
