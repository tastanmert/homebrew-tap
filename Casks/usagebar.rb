cask "usagebar" do
  version "0.88.7"
  sha256 "8a2e96088d7ad2c66a05d908e7090342fe888a4e9ffab4518139adc2dbbacd8c"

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
