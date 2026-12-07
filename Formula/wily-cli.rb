class WilyCli < Formula
  desc "Command-line tool for wily"
  homepage "https://wily.bot/"
  # GitHub Releases first: dl.wily.bot (Cloudflare) stalls at ~24 KB in Russia without a VPN.
  url "https://github.com/wilyhq/wily/releases/download/v0.1.15/wily-cli-0.1.15-f413bfc-macos-arm64.tar.gz"
  version "0.1.15"
  sha256 "20a359b0890ff4e39a9fd1e910640dc07ea0de2f8fcf9c117ebd5cb60c07d131"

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
