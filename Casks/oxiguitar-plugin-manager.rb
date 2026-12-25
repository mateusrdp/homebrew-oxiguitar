cask "oxiguitar-plugin-manager" do
  version "1.0.0"
  sha256 "d396d67c2dfbfa40b8ede43ebdeb6c93e47e5e824df27b84f42d8966843bd4ee"

  url "https://github.com/mateusrdp/oxiguitar-plugin-manager/releases/download/v#{version}/oxiguitar-plugin-manager-#{version}-macos-universal.zip"
  name "OxiGuitar Plugin Manager"
  desc "Lists, updates and removes OxiGuitar's plugins"
  homepage "https://github.com/mateusrdp/oxiguitar-plugin-manager"

  artifact "plugin-manager-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/plugin-manager-#{version}-macos-universal.oxp"

  # The plugin is ad-hoc signed, not notarized, so macOS can refuse to load it
  # while it carries the download's quarantine mark. It is cleared before the
  # move because the steps' sandbox can't write to the home folder.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
