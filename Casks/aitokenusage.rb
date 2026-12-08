cask "aitokenusage" do
  version "0.2.0"
  sha256 "3a6dffdbef4870aa4f2cf0b6ea933eb77d0b20acef5214d5b040ca3670137678"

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
