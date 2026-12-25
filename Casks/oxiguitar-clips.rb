cask "oxiguitar-clips" do
  version "1.0.0"
  sha256 "fc491c7989a17cf8ecdf7a02c81aa12584e119ba60c0945a8a9423628c1f0088"

  url "https://github.com/mateusrdp/oxiguitar-clips/releases/download/v#{version}/oxiguitar-clips-#{version}-macos-universal.zip"
  name "OxiGuitar Audio clips"
  desc "Plays audio files along with the score in OxiGuitar"
  homepage "https://github.com/mateusrdp/oxiguitar-clips"

  depends_on :macos
  container type: :naked

  artifact "clips-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/clips-#{version}-macos-universal.oxp"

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
