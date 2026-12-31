cask "oxiguitar" do
  version "1.0.3"
  sha256 "dc85a9e93bb15d5da77e9ddf6af2459d41713daadf5b8ef20434914d2effbed1"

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
