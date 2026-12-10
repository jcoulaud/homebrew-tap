cask "aitokenusage" do
  version "0.3.0"
  sha256 "1d9b6e91d316ffde806931822c443001564cdb02381801e66563235ffddfa2f4"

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
