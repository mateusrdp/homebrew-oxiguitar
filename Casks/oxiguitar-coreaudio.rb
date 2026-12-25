cask "oxiguitar-coreaudio" do
  version "1.0.0"
  sha256 "9b7e534336019c53fe36c785678698489dc1fc7490f761cb4f419583208d664f"

  url "https://github.com/mateusrdp/oxiguitar-coreaudio/releases/download/v#{version}/oxiguitar-coreaudio-#{version}-macos-universal.zip"
  name "OxiGuitar Core Audio output"
  desc "Sends OxiGuitar's sound to the speakers through Core Audio"
  homepage "https://github.com/mateusrdp/oxiguitar-coreaudio"

  artifact "audio-coreaudio-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/audio-coreaudio-#{version}-macos-universal.oxp"

  # The plugin is ad-hoc signed, not notarized, so macOS can refuse to load it
  # while it carries the download's quarantine mark. It is cleared before the
  # move because the steps' sandbox can't write to the home folder.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
