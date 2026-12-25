cask "oxiguitar-temperament" do
  version "1.0.0"
  sha256 "14c42784ad5c7c5486e615bdf5ea948e1d3d2419c6f8ecd36d40070d29f81381"

  url "https://github.com/mateusrdp/oxiguitar-temperament/releases/download/v#{version}/oxiguitar-temperament-#{version}-macos-universal.zip"
  name "OxiGuitar Temperament"
  desc "Plays OxiGuitar's fretted tracks with a real guitar's tuning quirks"
  homepage "https://github.com/mateusrdp/oxiguitar-temperament"

  depends_on :macos
  container type: :naked

  artifact "temperament-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/temperament-#{version}-macos-universal.oxp"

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
