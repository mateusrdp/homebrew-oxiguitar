cask "oxiguitar-tuxguitar" do
  version "1.0.0"
  sha256 "d6611e4bf57e2e064da3f547ad657612dcd8058a52510ea068be2de926ec5b97"

  url "https://github.com/mateusrdp/oxiguitar-tuxguitar/releases/download/v#{version}/oxiguitar-tuxguitar-#{version}-macos-universal.zip"
  name "OxiGuitar TuxGuitar"
  desc "Opens and saves TuxGuitar 2 files in OxiGuitar"
  homepage "https://github.com/mateusrdp/oxiguitar-tuxguitar"

  artifact "tuxguitar-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/tuxguitar-#{version}-macos-universal.oxp"

  # The plugin is ad-hoc signed, not notarized, so macOS can refuse to load it
  # while it carries the download's quarantine mark. It is cleared before the
  # move because the steps' sandbox can't write to the home folder.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
