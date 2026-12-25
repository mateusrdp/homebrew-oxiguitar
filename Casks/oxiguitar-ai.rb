cask "oxiguitar-ai" do
  version "1.0.0"
  sha256 "7599c7577c0a78166d51b6d6f9d4c63f3d8767146b12d6741f88f98f57832690"

  url "https://github.com/mateusrdp/oxiguitar-ai/releases/download/v#{version}/oxiguitar-ai-#{version}-macos-universal.zip"
  name "OxiGuitar AI assistant"
  desc "Chat with a language model that reads and writes the score in OxiGuitar"
  homepage "https://github.com/mateusrdp/oxiguitar-ai"

  artifact "ai-#{version}-macos-universal.oxp",
           target: "~/Library/Application Support/OxiGuitar/plugins/ai-#{version}-macos-universal.oxp"

  # The plugin is ad-hoc signed, not notarized, so macOS can refuse to load it
  # while it carries the download's quarantine mark. It is cleared before the
  # move because the steps' sandbox can't write to the home folder.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
