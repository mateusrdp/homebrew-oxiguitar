cask "oxiguitar-picking" do
  version "1.0.0"
  sha256 "11d4941e957880c4baaf3b1f0571e2e60b896fbaf4c75a971e6e726fb48cdc37"

  url "https://github.com/mateusrdp/oxiguitar-picking/releases/download/v#{version}/oxiguitar-picking-#{version}-macos-universal.zip"
  name "OxiGuitar Picking"
  desc "Plays OxiGuitar's notes as they are picked, with a pick or the fingers"
  homepage "https://github.com/mateusrdp/oxiguitar-picking"

  artifact "picking-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/picking-#{version}-macos-universal.oxp"

  # The plugin is ad-hoc signed, not notarized, so macOS can refuse to load it
  # while it carries the download's quarantine mark. It is cleared before the
  # move because the steps' sandbox can't write to the home folder.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
