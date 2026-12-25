cask "oxiguitar-vibrato" do
  version "1.0.0"
  sha256 "09d169502023db1546bb3f8aecb251b4a5a7bf2b3dfcb337a454f9d4efd31c81"

  url "https://github.com/mateusrdp/oxiguitar-vibrato/releases/download/v#{version}/oxiguitar-vibrato-#{version}-macos-universal.zip"
  name "OxiGuitar Vibrato"
  desc "Gives each vibrato in OxiGuitar its own depth, speed and randomness"
  homepage "https://github.com/mateusrdp/oxiguitar-vibrato"

  artifact "vibrato-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/vibrato-#{version}-macos-universal.oxp"

  # The plugin is ad-hoc signed, not notarized, so macOS can refuse to load it
  # while it carries the download's quarantine mark. It is cleared before the
  # move because the steps' sandbox can't write to the home folder.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
