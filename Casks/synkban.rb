cask "synkban" do
  version "1.5.0"
  sha256 "0b699374d7d9e660b8a3328c6c991657798a5fbd74668befa8913b7aa98d66fd"

  url "https://github.com/waschmittel/Synkban/releases/download/v#{version}/Synkban-v#{version}-mac-arm64.zip"
  name "Synkban"
  desc "Local-first, syncable kanban board and notes"
  homepage "https://github.com/waschmittel/Synkban"

  depends_on arch: :arm64
  depends_on :macos

  app "Synkban.app"

  # Release builds are unsigned, so macOS Gatekeeper would refuse to open a quarantined copy.
  preflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{staged_path}}/Synkban.app"]
  end

  zap trash: [
    "~/Library/Application Support/synkban",
    "~/Library/Caches/com.synkban.app",
    "~/Library/Preferences/com.synkban.app.plist",
    "~/Library/Saved Application State/com.synkban.app.savedState",
  ]
end
