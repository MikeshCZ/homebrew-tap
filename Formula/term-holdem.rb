class TermHoldem < Formula
  desc "Texas Hold'em poker in the terminal against computer opponents"
  homepage "https://github.com/MikeshCZ/Term-Holdem"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/MikeshCZ/Term-Holdem/releases/download/v1.1.0/term-holdem-v1.1.0-macos-arm64.tar.gz"
      sha256 "af4526aaac93a99074184b5ce0e4d9f75ef2fbfb4502cc0ae378d2cf0ca5f0db"
    end

    on_intel do
      url "https://github.com/MikeshCZ/Term-Holdem/releases/download/v1.1.0/term-holdem-v1.1.0-macos-x86_64.tar.gz"
      sha256 "08d5fff585a424b516bfda00ee19ae80a1b6413f8fd0db338983a224e66522e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MikeshCZ/Term-Holdem/releases/download/v1.1.0/term-holdem-v1.1.0-linux-arm64.tar.gz"
      sha256 "9260fb7866f0e61f6e5bedaa53c5406ffd04a4ab17e237d913ea78cdfbce8e53"
    end

    on_intel do
      url "https://github.com/MikeshCZ/Term-Holdem/releases/download/v1.1.0/term-holdem-v1.1.0-linux-x86_64.tar.gz"
      sha256 "8228b25faa2b994a711dc5b89890700f9444c3343480f9702c46ae4d1aacc972"
    end
  end

  def install
    bin.install "term-holdem"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-holdem --version")
  end
end
