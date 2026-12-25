cask "oxiguitar-musicxml" do
  version "1.0.0"
  sha256 "15effb2d80aaa9fcd6f951f48f06e24b10fa3103549b425aebddfbc223bf6207"

  url "https://github.com/mateusrdp/oxiguitar-musicxml/releases/download/v#{version}/oxiguitar-musicxml-#{version}-macos-universal.zip"
  name "OxiGuitar MusicXML"
  desc "Opens and saves MusicXML files in OxiGuitar"
  homepage "https://github.com/mateusrdp/oxiguitar-musicxml"

  artifact "musicxml-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/musicxml-#{version}-macos-universal.oxp"

  # The plugin is ad-hoc signed, not notarized, so macOS can refuse to load it
  # while it carries the download's quarantine mark. It is cleared before the
  # move because the steps' sandbox can't write to the home folder.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
