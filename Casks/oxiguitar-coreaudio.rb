cask "oxiguitar-coreaudio" do
  version "1.0.0"
  sha256 "9b7e534336019c53fe36c785678698489dc1fc7490f761cb4f419583208d664f"

  url "https://github.com/mateusrdp/oxiguitar-coreaudio/releases/download/v#{version}/oxiguitar-coreaudio-#{version}-macos-universal.zip"
  name "OxiGuitar Core Audio output"
  desc "Sends OxiGuitar's sound to the speakers through Core Audio"
  homepage "https://github.com/mateusrdp/oxiguitar-coreaudio"

  depends_on :macos
  container type: :naked

  artifact "audio-coreaudio-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/audio-coreaudio-#{version}-macos-universal.oxp"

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
