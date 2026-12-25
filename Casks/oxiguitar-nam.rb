cask "oxiguitar-nam" do
  version "1.0.0"
  sha256 "b49ba54aac452fd34724f2cbcc6383268a37340078b28cb15eec103568fed869"

  url "https://github.com/mateusrdp/oxiguitar-nam/releases/download/v#{version}/oxiguitar-nam-#{version}-macos-universal.zip"
  name "OxiGuitar NAM"
  desc "Amp models and cabinets on OxiGuitar's guitar and bass tracks"
  homepage "https://github.com/mateusrdp/oxiguitar-nam"

  depends_on cask: "mateusrdp/oxiguitar/oxiguitar-midi"
  depends_on :macos
  container type: :naked

  artifact "nam-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/nam-#{version}-macos-universal.oxp"

  # An .oxp file is a tar archive, and Homebrew unpacks an archive it finds
  # alone in another, so the zip is kept as it is and unzipped here. The
  # download's quarantine mark is cleared because macOS can refuse to load a
  # plugin that has it and isn't notarized.
  preflight_steps do
    run "/usr/bin/unzip", args: ["-q", "{{staged_path}}/*.zip", "-d", "{{staged_path}}"]
    remove "*.zip"
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
