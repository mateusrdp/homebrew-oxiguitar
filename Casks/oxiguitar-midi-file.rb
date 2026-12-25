cask "oxiguitar-midi-file" do
  version "1.0.0"
  sha256 "1db6b8c0770950bde55e4886f9416786c26d12bbd6e52cc38e711b024841f0bc"

  url "https://github.com/mateusrdp/oxiguitar-midi-file/releases/download/v#{version}/oxiguitar-midi-file-#{version}-macos-universal.zip"
  name "OxiGuitar MIDI files"
  desc "Opens and saves Standard MIDI Files in OxiGuitar"
  homepage "https://github.com/mateusrdp/oxiguitar-midi-file"

  depends_on :macos
  container type: :naked

  artifact "midi-file-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/midi-file-#{version}-macos-universal.oxp"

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
