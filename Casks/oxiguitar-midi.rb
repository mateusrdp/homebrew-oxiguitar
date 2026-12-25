cask "oxiguitar-midi" do
  version "1.0.0"
  sha256 "7e599d80af3be989e5da99a31f69adc27f295665004745c0d7b3fab7e826d9b1"

  url "https://github.com/mateusrdp/oxiguitar-midi/releases/download/v#{version}/oxiguitar-midi-#{version}-macos-universal.zip"
  name "OxiGuitar MIDI"
  desc "Plays OxiGuitar scores with SoundFont, DLS and SFZ sound sets"
  homepage "https://github.com/mateusrdp/oxiguitar-midi"

  artifact "midi-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/midi-#{version}-macos-universal.oxp"

  # The plugin is ad-hoc signed, not notarized, so macOS can refuse to load it
  # while it carries the download's quarantine mark. It is cleared before the
  # move because the steps' sandbox can't write to the home folder.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
