cask "oxiguitar-alphatex" do
  version "1.0.0"
  sha256 "32d948b920d9f4e0d453ae899f347888934e0f13b94e484e2dfdc6922b58eae8"

  url "https://github.com/mateusrdp/oxiguitar-alphatex/releases/download/v#{version}/oxiguitar-alphatex-#{version}-macos-universal.zip"
  name "OxiGuitar alphaTex"
  desc "Opens, saves and copies alphaTex in OxiGuitar"
  homepage "https://github.com/mateusrdp/oxiguitar-alphatex"

  depends_on :macos
  container type: :naked

  artifact "alphatex-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/alphatex-#{version}-macos-universal.oxp"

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
