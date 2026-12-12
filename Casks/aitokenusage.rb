cask "aitokenusage" do
  version "0.5.0"
  sha256 "eb58b0616b63b8800f326372f57f9b2486f914241573b4b9235b573d03d16e23"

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
