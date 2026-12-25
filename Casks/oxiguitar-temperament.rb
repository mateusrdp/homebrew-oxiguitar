cask "oxiguitar-temperament" do
  version "1.0.0"
  sha256 "14c42784ad5c7c5486e615bdf5ea948e1d3d2419c6f8ecd36d40070d29f81381"

  url "https://github.com/mateusrdp/oxiguitar-temperament/releases/download/v#{version}/oxiguitar-temperament-#{version}-macos-universal.zip"
  name "OxiGuitar Temperament"
  desc "Plays OxiGuitar's fretted tracks with a real guitar's tuning quirks"
  homepage "https://github.com/mateusrdp/oxiguitar-temperament"

  artifact "temperament-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/temperament-#{version}-macos-universal.oxp"

  # The plugin is ad-hoc signed, not notarized, so macOS can refuse to load it
  # while it carries the download's quarantine mark. It is cleared before the
  # move because the steps' sandbox can't write to the home folder.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
