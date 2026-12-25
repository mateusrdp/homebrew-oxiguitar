cask "oxiguitar-wah" do
  version "1.0.0"
  sha256 "16537917da67e93750d4d090358664cbb303122f846d8df9e95fbd0578985be3"

  url "https://github.com/mateusrdp/oxiguitar-wah/releases/download/v#{version}/oxiguitar-wah-#{version}-macos-universal.zip"
  name "OxiGuitar Wah-wah"
  desc "Writes and plays wah-wah marks in OxiGuitar"
  homepage "https://github.com/mateusrdp/oxiguitar-wah"

  artifact "wah-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/wah-#{version}-macos-universal.oxp"

  # The plugin is ad-hoc signed, not notarized, so macOS can refuse to load it
  # while it carries the download's quarantine mark. It is cleared before the
  # move because the steps' sandbox can't write to the home folder.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
