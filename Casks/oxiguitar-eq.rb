cask "oxiguitar-eq" do
  version "1.0.0"
  sha256 "7bfbc1ee0fb36dcad0847e4e37a8af50f1b083caf4d2cab0f2f192a9f197e421"

  url "https://github.com/mateusrdp/oxiguitar-eq/releases/download/v#{version}/oxiguitar-eq-#{version}-macos-universal.zip"
  name "OxiGuitar Equalizer"
  desc "Three-band or ten-band equalizer on any OxiGuitar track"
  homepage "https://github.com/mateusrdp/oxiguitar-eq"

  depends_on :macos
  container type: :naked

  artifact "eq-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/eq-#{version}-macos-universal.oxp"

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
