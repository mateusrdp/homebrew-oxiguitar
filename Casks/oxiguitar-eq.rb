cask "oxiguitar-eq" do
  version "1.0.0"
  sha256 "7bfbc1ee0fb36dcad0847e4e37a8af50f1b083caf4d2cab0f2f192a9f197e421"

  url "https://github.com/mateusrdp/oxiguitar-eq/releases/download/v#{version}/oxiguitar-eq-#{version}-macos-universal.zip"
  name "OxiGuitar Equalizer"
  desc "Three-band or ten-band equalizer on any OxiGuitar track"
  homepage "https://github.com/mateusrdp/oxiguitar-eq"

  artifact "eq-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/eq-#{version}-macos-universal.oxp"

  # The plugin is ad-hoc signed, not notarized, so macOS can refuse to load it
  # while it carries the download's quarantine mark. It is cleared before the
  # move because the steps' sandbox can't write to the home folder.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
