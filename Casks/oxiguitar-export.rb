cask "oxiguitar-export" do
  version "1.0.0"
  sha256 "d6d11a7fc573a04e2261dbe649cd07567bb77fc634cc507a9b0258eef6e7bf70"

  url "https://github.com/mateusrdp/oxiguitar-export/releases/download/v#{version}/oxiguitar-export-#{version}-macos-universal.zip"
  name "OxiGuitar Audio export"
  desc "Exports OxiGuitar scores as WAV, FLAC, MP3 or Opus"
  homepage "https://github.com/mateusrdp/oxiguitar-export"

  artifact "export-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/export-#{version}-macos-universal.oxp"

  # The plugin is ad-hoc signed, not notarized, so macOS can refuse to load it
  # while it carries the download's quarantine mark. It is cleared before the
  # move because the steps' sandbox can't write to the home folder.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
