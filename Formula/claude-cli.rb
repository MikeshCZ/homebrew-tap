class ClaudeCli < Formula
  desc "Simple CLI application for communicating with the Anthropic Claude API"
  homepage "https://github.com/MikeshCZ/claude-cli"
  url "https://github.com/MikeshCZ/claude-cli/releases/download/v1.3.1/v1.3.1.tar.gz"
  sha256 "bbc613de68734f72a803a4d75fa0e1e3dc523ce338ca68ae8af3b14db698ac69"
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
