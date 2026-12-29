cask "oxiguitar-abc" do
  version "1.0.0"
  sha256 "13913383e8b89f6d80140d9ca736bb0eca9d7c2e7642f2572d052c0707f1a05f"

  url "https://github.com/mateusrdp/oxiguitar-abc/releases/download/v#{version}/oxiguitar-abc-#{version}-macos-universal.zip"
  name "OxiGuitar ABC"
  desc "Opens, saves and copies ABC notation in OxiGuitar"
  homepage "https://github.com/mateusrdp/oxiguitar-abc"

  depends_on :macos
  container type: :naked

  artifact "abc-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/abc-#{version}-macos-universal.oxp"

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
