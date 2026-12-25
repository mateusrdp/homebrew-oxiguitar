cask "oxiguitar-wah" do
  version "1.0.0"
  sha256 "16537917da67e93750d4d090358664cbb303122f846d8df9e95fbd0578985be3"

  url "https://github.com/mateusrdp/oxiguitar-wah/releases/download/v#{version}/oxiguitar-wah-#{version}-macos-universal.zip"
  name "OxiGuitar Wah-wah"
  desc "Writes and plays wah-wah marks in OxiGuitar"
  homepage "https://github.com/mateusrdp/oxiguitar-wah"

  depends_on :macos
  container type: :naked

  artifact "wah-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/wah-#{version}-macos-universal.oxp"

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
