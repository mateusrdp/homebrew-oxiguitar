cask "oxiguitar-midi-file" do
  version "1.0.0"
  sha256 "1db6b8c0770950bde55e4886f9416786c26d12bbd6e52cc38e711b024841f0bc"

  url "https://github.com/mateusrdp/oxiguitar-midi-file/releases/download/v#{version}/oxiguitar-midi-file-#{version}-macos-universal.zip"
  name "OxiGuitar MIDI files"
  desc "Opens and saves Standard MIDI Files in OxiGuitar"
  homepage "https://github.com/mateusrdp/oxiguitar-midi-file"

  artifact "midi-file-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/midi-file-#{version}-macos-universal.oxp"

  # The plugin is ad-hoc signed, not notarized, so macOS can refuse to load it
  # while it carries the download's quarantine mark. It is cleared before the
  # move because the steps' sandbox can't write to the home folder.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
