cask "usagebar" do
  version "0.88.0"
  sha256 "19706965de01526ad4eb3a65351e88a548820957481fda65f84201ca21a4542f"

  url "https://github.com/tastanmert/UsageBar/releases/download/v#{version}/UsageBar-#{version}.dmg"
  name "UsageBar"
  desc "Menu bar app for Claude and Codex subscription usage limits"
  homepage "https://github.com/tastanmert/UsageBar"

  livecheck do
    url :url
    strategy :github_latest
  end

  # UsageBar updates itself through Sparkle.
  auto_updates true
  depends_on macos: :sonoma

  app "UsageBar.app"

  zap trash: [
    "~/.usagebar",
    "~/Library/Caches/app.usagebar.UsageBar",
    "~/Library/Preferences/app.usagebar.UsageBar.plist",
  ]

  caveats <<~EOS
    UsageBar is not notarized yet. On first launch macOS may block it:
    open System Settings > Privacy & Security and choose Open Anyway.
  EOS
end
