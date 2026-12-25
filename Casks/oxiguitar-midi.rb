cask "oxiguitar-midi" do
  version "1.0.0"
  sha256 "7e599d80af3be989e5da99a31f69adc27f295665004745c0d7b3fab7e826d9b1"

  url "https://github.com/mateusrdp/oxiguitar-midi/releases/download/v#{version}/oxiguitar-midi-#{version}-macos-universal.zip"
  name "OxiGuitar MIDI"
  desc "Plays OxiGuitar scores with SoundFont, DLS and SFZ sound sets"
  homepage "https://github.com/mateusrdp/oxiguitar-midi"

  depends_on :macos
  container type: :naked

  artifact "midi-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/midi-#{version}-macos-universal.oxp"

  # An .oxp file is a tar archive, and Homebrew unpacks an archive it finds
  # alone in another, so the zip is kept as it is and unzipped here. The
  # download's quarantine mark is cleared because macOS can refuse to load a
  # plugin that has it and isn't notarized.
  preflight_steps do
    run "/usr/bin/unzip", args: ["-q", "{{staged_path}}/*.zip", "-d", "{{staged_path}}"]
    remove "*.zip"
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
