cask "oxiguitar-volume" do
  version "1.0.0"
  sha256 "087bdf51741b2e2c927b3aa49459c374d451c43db6c7e7109c4a4b8d34a75b0b"

  url "https://github.com/mateusrdp/oxiguitar-volume/releases/download/v#{version}/oxiguitar-volume-#{version}-macos-universal.zip"
  name "OxiGuitar Volume"
  desc "Volume pedal on every OxiGuitar track, for fades and swells"
  homepage "https://github.com/mateusrdp/oxiguitar-volume"

  depends_on :macos
  container type: :naked

  artifact "volume-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/volume-#{version}-macos-universal.oxp"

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
