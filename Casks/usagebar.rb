cask "usagebar" do
  version "0.88.6"
  sha256 "f73a8be1347c09f282328be5a0701e87384f2b929da222f90e4b067cfc9af255"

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
