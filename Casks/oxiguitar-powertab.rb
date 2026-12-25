cask "oxiguitar-powertab" do
  version "1.0.0"
  sha256 "30a4190cf2c2458d0bd02f50c10d678107657c7de83eeb7764c50db140d2b728"

  url "https://github.com/mateusrdp/oxiguitar-powertab/releases/download/v#{version}/oxiguitar-powertab-#{version}-macos-universal.zip"
  name "OxiGuitar Power Tab"
  desc "Opens and saves Power Tab Editor files in OxiGuitar"
  homepage "https://github.com/mateusrdp/oxiguitar-powertab"

  depends_on :macos
  container type: :naked

  artifact "powertab-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/powertab-#{version}-macos-universal.oxp"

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
