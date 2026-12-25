cask "oxiguitar-plugin-manager" do
  version "1.0.0"
  sha256 "d396d67c2dfbfa40b8ede43ebdeb6c93e47e5e824df27b84f42d8966843bd4ee"

  url "https://github.com/mateusrdp/oxiguitar-plugin-manager/releases/download/v#{version}/oxiguitar-plugin-manager-#{version}-macos-universal.zip"
  name "OxiGuitar Plugin Manager"
  desc "Lists, updates and removes OxiGuitar's plugins"
  homepage "https://github.com/mateusrdp/oxiguitar-plugin-manager"

  depends_on :macos
  container type: :naked

  artifact "plugin-manager-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/plugin-manager-#{version}-macos-universal.oxp"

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
