cask "oxiguitar-clips" do
  version "1.0.0"
  sha256 "fc491c7989a17cf8ecdf7a02c81aa12584e119ba60c0945a8a9423628c1f0088"

  url "https://github.com/mateusrdp/oxiguitar-clips/releases/download/v#{version}/oxiguitar-clips-#{version}-macos-universal.zip"
  name "OxiGuitar Audio clips"
  desc "Plays audio files along with the score in OxiGuitar"
  homepage "https://github.com/mateusrdp/oxiguitar-clips"

  artifact "clips-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/clips-#{version}-macos-universal.oxp"

  # The plugin is ad-hoc signed, not notarized, so macOS can refuse to load it
  # while it carries the download's quarantine mark. It is cleared before the
  # move because the steps' sandbox can't write to the home folder.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
