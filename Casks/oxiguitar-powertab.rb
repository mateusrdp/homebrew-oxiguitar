cask "oxiguitar-powertab" do
  version "1.0.0"
  sha256 "30a4190cf2c2458d0bd02f50c10d678107657c7de83eeb7764c50db140d2b728"

  url "https://github.com/mateusrdp/oxiguitar-powertab/releases/download/v#{version}/oxiguitar-powertab-#{version}-macos-universal.zip"
  name "OxiGuitar Power Tab"
  desc "Opens and saves Power Tab Editor files in OxiGuitar"
  homepage "https://github.com/mateusrdp/oxiguitar-powertab"

  artifact "powertab-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/powertab-#{version}-macos-universal.oxp"

  # The plugin is ad-hoc signed, not notarized, so macOS can refuse to load it
  # while it carries the download's quarantine mark. It is cleared before the
  # move because the steps' sandbox can't write to the home folder.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
