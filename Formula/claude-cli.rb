class ClaudeCli < Formula
  desc "Simple CLI application for communicating with the Anthropic Claude API"
  homepage "https://github.com/MikeshCZ/claude-cli"
  url "https://github.com/MikeshCZ/claude-cli/releases/download/v1.3.1/v1.3.1.tar.gz"
  sha256 "3e297855f1b68e64473dd322aa9e1d332479f99ea160d51a74b2f89ac71b5f63"
  license "GPL-3.0-or-later"

  depends_on "jq"
  uses_from_macos "curl"

  def install
    bin.install "claude-cli"
  end

  def caveats
    <<~EOS
      To use claude-cli, you need to:
      1. Get an API key from https://console.anthropic.com/
      2. Set the API key: claude-cli -k YOUR_API_KEY

      Optional dependency for better formatting:
        brew install glow
    EOS
  end

  test do
    assert_match "Claude-CLI", shell_output("#{bin}/claude-cli -v")
  end
end
