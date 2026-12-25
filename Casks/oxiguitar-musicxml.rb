cask "oxiguitar-musicxml" do
  version "1.0.0"
  sha256 "15effb2d80aaa9fcd6f951f48f06e24b10fa3103549b425aebddfbc223bf6207"

  url "https://github.com/mateusrdp/oxiguitar-musicxml/releases/download/v#{version}/oxiguitar-musicxml-#{version}-macos-universal.zip"
  name "OxiGuitar MusicXML"
  desc "Opens and saves MusicXML files in OxiGuitar"
  homepage "https://github.com/mateusrdp/oxiguitar-musicxml"

  depends_on :macos
  container type: :naked

  artifact "musicxml-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/musicxml-#{version}-macos-universal.oxp"

  # An .oxp file is a tar archive, and Homebrew unpacks an archive it finds
  # alone in another, so the zip is kept as it is and unzipped here. This also
  # leaves out the download's quarantine mark, with which macOS can refuse to
  # load a plugin that isn't notarized.
  preflight_steps do
    run "/usr/bin/unzip", args: ["-q", "{{staged_path}}/*.zip", "-d", "{{staged_path}}"]
    remove "*.zip"
  end

  zap :not_required
end
