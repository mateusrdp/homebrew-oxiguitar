cask "oxiguitar-ai" do
  version "1.0.0"
  sha256 "7599c7577c0a78166d51b6d6f9d4c63f3d8767146b12d6741f88f98f57832690"

  url "https://github.com/mateusrdp/oxiguitar-ai/releases/download/v#{version}/oxiguitar-ai-#{version}-macos-universal.zip"
  name "OxiGuitar AI assistant"
  desc "Chat with a language model that reads and writes the score in OxiGuitar"
  homepage "https://github.com/mateusrdp/oxiguitar-ai"

  depends_on :macos
  container type: :naked

  artifact "ai-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/ai-#{version}-macos-universal.oxp"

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
