cask "oxiguitar-tabit" do
  version "1.0.0"
  sha256 "f658a17a90d4c91bb5c6cc58c372b442a0256e3b341b5f59e62e6168fbaecd26"

  url "https://github.com/mateusrdp/oxiguitar-tabit/releases/download/v#{version}/oxiguitar-tabit-#{version}-macos-universal.zip"
  name "OxiGuitar TabIt"
  desc "Opens and saves TabIt files in OxiGuitar"
  homepage "https://github.com/mateusrdp/oxiguitar-tabit"

  depends_on :macos
  container type: :naked

  artifact "tabit-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/tabit-#{version}-macos-universal.oxp"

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
