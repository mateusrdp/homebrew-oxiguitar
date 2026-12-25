cask "oxiguitar-guitarpro" do
  version "1.0.0"
  sha256 "2dc83d78b68eb184fd526236ec6ae6e9cf315a8e1658491d63c24f925d4275fc"

  url "https://github.com/mateusrdp/oxiguitar-guitarpro/releases/download/v#{version}/oxiguitar-guitarpro-#{version}-macos-universal.zip"
  name "OxiGuitar Guitar Pro"
  desc "Opens Guitar Pro 3 to 8 files in OxiGuitar and saves .gp5 and .gp"
  homepage "https://github.com/mateusrdp/oxiguitar-guitarpro"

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

  # The plugin is ad-hoc signed, not notarized, so macOS can refuse to load it
  # while it carries the download's quarantine mark. It is cleared before the
  # move because the steps' sandbox can't write to the home folder.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
