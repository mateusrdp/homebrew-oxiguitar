cask "oxiguitar-guitarpro" do
  version "1.0.0"
  sha256 "2dc83d78b68eb184fd526236ec6ae6e9cf315a8e1658491d63c24f925d4275fc"

  url "https://github.com/mateusrdp/oxiguitar-guitarpro/releases/download/v#{version}/oxiguitar-guitarpro-#{version}-macos-universal.zip"
  name "OxiGuitar Guitar Pro"
  desc "Opens Guitar Pro 3 to 8 files in OxiGuitar and saves .gp5 and .gp"
  homepage "https://github.com/mateusrdp/oxiguitar-guitarpro"

  depends_on :macos
  container type: :naked

  artifact "gp-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/gp-#{version}-macos-universal.oxp"
  artifact "gp3-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/gp3-#{version}-macos-universal.oxp"
  artifact "gp4-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/gp4-#{version}-macos-universal.oxp"
  artifact "gp5-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/gp5-#{version}-macos-universal.oxp"
  artifact "gpx-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/gpx-#{version}-macos-universal.oxp"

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
