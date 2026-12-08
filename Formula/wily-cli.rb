class WilyCli < Formula
  desc "Command-line tool for wily"
  homepage "https://wily.bot/"
  # GitHub Releases first: dl.wily.bot (Cloudflare) stalls at ~24 KB in Russia without a VPN.
  url "https://github.com/wilyhq/wily/releases/download/v0.1.17/wily-cli-0.1.17-d0b35d1-macos-arm64.tar.gz"
  version "0.1.17"
  sha256 "70b18ea45f4680298c796c218bd3683e9f0c804112135ff15dc393fedc042ee7"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "wily"
    generate_completions_from_executable(bin/"wily", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wily --version")
  end
end
