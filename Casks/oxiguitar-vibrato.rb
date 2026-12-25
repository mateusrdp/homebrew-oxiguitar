cask "oxiguitar-vibrato" do
  version "1.0.0"
  sha256 "09d169502023db1546bb3f8aecb251b4a5a7bf2b3dfcb337a454f9d4efd31c81"

  url "https://github.com/mateusrdp/oxiguitar-vibrato/releases/download/v#{version}/oxiguitar-vibrato-#{version}-macos-universal.zip"
  name "OxiGuitar Vibrato"
  desc "Gives each vibrato in OxiGuitar its own depth, speed and randomness"
  homepage "https://github.com/mateusrdp/oxiguitar-vibrato"

  depends_on :macos
  container type: :naked

  artifact "vibrato-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/vibrato-#{version}-macos-universal.oxp"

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
