cask "oxiguitar-export" do
  version "1.0.0"
  sha256 "d6d11a7fc573a04e2261dbe649cd07567bb77fc634cc507a9b0258eef6e7bf70"

  url "https://github.com/mateusrdp/oxiguitar-export/releases/download/v#{version}/oxiguitar-export-#{version}-macos-universal.zip"
  name "OxiGuitar Audio export"
  desc "Exports OxiGuitar scores as WAV, FLAC, MP3 or Opus"
  homepage "https://github.com/mateusrdp/oxiguitar-export"

  depends_on :macos
  container type: :naked

  artifact "export-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/export-#{version}-macos-universal.oxp"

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
