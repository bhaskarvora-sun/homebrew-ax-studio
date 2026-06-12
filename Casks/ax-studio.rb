cask "ax-studio" do
  version "1.3.7"
  sha256 "85134c5f3a9bdc535433c1031292c34c6d874b988eb32f6e253d95f8a1113ca8"

  url "https://github.com/defai-digital/ax-studio/releases/download/v#{version}/Ax-Studio_#{version}_aarch64.dmg"
  name "AX Studio"
  desc "AI workspace for cloud models, local inference, tools, artifacts, and research workflows"
  homepage "https://github.com/defai-digital/ax-studio"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Ax-Studio.app"

  postflight do
    system_command "/usr/bin/xattr",
      args: ["-cr", "#{appdir}/Ax-Studio.app"]
  end

  zap trash: [
    "~/Library/Application Support/Ax-Studio",
    "~/Library/Caches/ai.axstudio.app",
    "~/Library/Logs/Ax-Studio",
    "~/Library/Preferences/ai.axstudio.app.plist",
    "~/Library/Saved Application State/ai.axstudio.app.savedState",
  ]
end
