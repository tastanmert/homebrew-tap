cask "usagebar" do
  version "0.88.13"
  sha256 "c9762e8d21f325f3f1fc563297a2b8881af842661e071fc3830bdf294e2af1ea"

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
