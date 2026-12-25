cask "oxiguitar-picking" do
  version "1.0.0"
  sha256 "11d4941e957880c4baaf3b1f0571e2e60b896fbaf4c75a971e6e726fb48cdc37"

  url "https://github.com/mateusrdp/oxiguitar-picking/releases/download/v#{version}/oxiguitar-picking-#{version}-macos-universal.zip"
  name "OxiGuitar Picking"
  desc "Plays OxiGuitar's notes as they are picked, with a pick or the fingers"
  homepage "https://github.com/mateusrdp/oxiguitar-picking"

  depends_on :macos
  container type: :naked

  artifact "picking-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/picking-#{version}-macos-universal.oxp"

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
