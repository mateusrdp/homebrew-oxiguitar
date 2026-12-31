cask "oxiguitar-musicxml" do
  version "1.2.0"
  sha256 "e497c0fd0ab9210d8dc8339ccac441a83ce118c4cf84981cb7f1521fd16556fe"

  url "https://github.com/mateusrdp/oxiguitar-musicxml/releases/download/v#{version}/oxiguitar-musicxml-#{version}-macos-universal.zip"
  name "OxiGuitar MusicXML"
  desc "Opens and saves MusicXML files in OxiGuitar"
  homepage "https://github.com/mateusrdp/oxiguitar-musicxml"

  depends_on :macos
  container type: :naked

  artifact "musicxml-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/musicxml-#{version}-macos-universal.oxp"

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
