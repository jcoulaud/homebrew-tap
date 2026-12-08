cask "aitokenusage" do
  version "0.1.2"
  sha256 "ce4d1cbb33bd3ce0ea27bddc09a34f64333cd9fa70504c96e4758f7ba08ce2f6"

  url "https://github.com/jcoulaud/aitokenusage/releases/download/v#{version}/AITokenUsage-#{version}.dmg"
  name "AI Token Usage"
  desc "Claude Code, Codex and Antigravity usage limits in the menu bar"
  homepage "https://aitokenusage.app"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "AI Token Usage.app"

  zap trash: [
    "~/Library/Caches/app.aitokenusage",
    "~/Library/HTTPStorages/app.aitokenusage",
    "~/Library/Preferences/app.aitokenusage.plist",
  ]
end
