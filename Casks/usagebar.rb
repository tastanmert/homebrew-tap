cask "usagebar" do
  version "0.87.2"
  sha256 "a98e91c7fc0e71d0df362ab83b6a17e491974e882a926115d04d0b8fe56ce6f8"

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
  depends_on macos: ">= :sonoma"

  app "UsageBar.app"

  zap trash: [
    "~/.usagebar",
    "~/Library/Preferences/app.usagebar.UsageBar.plist",
    "~/Library/Caches/app.usagebar.UsageBar",
  ]

  caveats <<~EOS
    UsageBar is not notarized yet. On first launch macOS may block it:
    open System Settings > Privacy & Security and choose Open Anyway.
  EOS
end
