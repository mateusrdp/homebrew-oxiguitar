cask "oxiguitar-volume" do
  version "1.0.0"
  sha256 "087bdf51741b2e2c927b3aa49459c374d451c43db6c7e7109c4a4b8d34a75b0b"

  url "https://github.com/mateusrdp/oxiguitar-volume/releases/download/v#{version}/oxiguitar-volume-#{version}-macos-universal.zip"
  name "OxiGuitar Volume"
  desc "Volume pedal on every OxiGuitar track, for fades and swells"
  homepage "https://github.com/mateusrdp/oxiguitar-volume"

  artifact "volume-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/volume-#{version}-macos-universal.oxp"

  # The plugin is ad-hoc signed, not notarized, so macOS can refuse to load it
  # while it carries the download's quarantine mark. It is cleared before the
  # move because the steps' sandbox can't write to the home folder.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
