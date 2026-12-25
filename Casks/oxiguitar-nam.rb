cask "oxiguitar-nam" do
  version "1.0.0"
  sha256 "b49ba54aac452fd34724f2cbcc6383268a37340078b28cb15eec103568fed869"

  url "https://github.com/mateusrdp/oxiguitar-nam/releases/download/v#{version}/oxiguitar-nam-#{version}-macos-universal.zip"
  name "OxiGuitar NAM"
  desc "Amp models and cabinets on OxiGuitar's guitar and bass tracks"
  homepage "https://github.com/mateusrdp/oxiguitar-nam"

  depends_on cask: "mateusrdp/oxiguitar/oxiguitar-midi"

  artifact "nam-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/nam-#{version}-macos-universal.oxp"

  # The plugin is ad-hoc signed, not notarized, so macOS can refuse to load it
  # while it carries the download's quarantine mark. It is cleared before the
  # move because the steps' sandbox can't write to the home folder.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
