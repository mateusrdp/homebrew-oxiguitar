cask "oxiguitar" do
  version "1.0.1"
  sha256 "0ba087283a335715dd9f3a06e48071fffc039b5a6456ec9841fe111844618c3a"

  url "https://github.com/mateusrdp/oxiguitar/releases/download/v#{version}/OxiGuitar-#{version}-macos-universal.dmg"
  name "OxiGuitar"
  desc "Guitar tablature and score viewer, editor and player"
  homepage "https://github.com/mateusrdp/oxiguitar"

  # The app holds no plugin: these three open Guitar Pro files, play them and
  # send the sound to the speakers.
  depends_on cask: "mateusrdp/oxiguitar/oxiguitar-coreaudio"
  depends_on cask: "mateusrdp/oxiguitar/oxiguitar-guitarpro"
  depends_on cask: "mateusrdp/oxiguitar/oxiguitar-midi"
  depends_on :macos

  app "OxiGuitar.app"

  zap trash: [
    "~/Library/Application Support/OxiGuitar",
    "~/Library/Caches/OxiGuitar",
  ]

  # Casks can't suggest others, so this lists what the .deb and .rpm suggest.
  caveats <<~EOS
    The first time, macOS asks about OxiGuitar because it isn't notarized: allow it
    in System Settings > Privacy & Security > Open Anyway.

    Suggested plugins, each a cask of its own:
      oxiguitar-picking oxiguitar-vibrato oxiguitar-volume oxiguitar-nam
      oxiguitar-eq oxiguitar-wah oxiguitar-musicxml oxiguitar-midi-file
      oxiguitar-tuxguitar oxiguitar-powertab oxiguitar-tabit
      oxiguitar-alphatex oxiguitar-abc
  EOS
end
