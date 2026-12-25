cask "oxiguitar-tuxguitar" do
  version "1.0.0"
  sha256 "d6611e4bf57e2e064da3f547ad657612dcd8058a52510ea068be2de926ec5b97"

  url "https://github.com/mateusrdp/oxiguitar-tuxguitar/releases/download/v#{version}/oxiguitar-tuxguitar-#{version}-macos-universal.zip"
  name "OxiGuitar TuxGuitar"
  desc "Opens and saves TuxGuitar 2 files in OxiGuitar"
  homepage "https://github.com/mateusrdp/oxiguitar-tuxguitar"

  depends_on :macos
  container type: :naked

  artifact "tuxguitar-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/tuxguitar-#{version}-macos-universal.oxp"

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
