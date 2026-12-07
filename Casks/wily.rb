cask "wily" do
  version "0.1.15,f413bfc"
  sha256 "5246db1abfa5b1d471b63673d0ae2615cadf4bea26718531acb99812c3d076dd"

  # GitHub Releases, not dl.wily.bot: Cloudflare stalls at ~24 KB in Russia without a VPN (measured 22.11.2026).
  url "https://github.com/wilyhq/wily/releases/download/v#{version.csv.first}/wily-#{version.csv.first}-#{version.csv.second}-macos-arm64.zip",
      verified: "github.com/wilyhq/wily/"
  name "wily"
  desc "Desktop app and command-line tool for wily"
  homepage "https://wily.bot/"

  # The app checks updates.wily.bot itself (Settings → Updates) and replaces itself.
  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "wily.app"
  binary "#{appdir}/wily.app/Contents/MacOS/wily"

  caveats <<~EOS
    This temporary build is ad-hoc signed, not notarized. On first launch,
    macOS may require approval in System Settings > Privacy & Security.
    Verify the published SHA-256; do not disable Gatekeeper globally.
  EOS

  zap trash: "~/Library/Application Support/bot.wily.wily"
end
