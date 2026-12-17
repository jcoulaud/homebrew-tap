cask "aitokenusage" do
  version "0.6.0"
  sha256 "0be6911ac7044e882cc70927d942fc396e217b6add52739cd71ea24ecc01bc3d"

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
