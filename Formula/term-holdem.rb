class TermHoldem < Formula
  desc "Texas Hold'em poker in the terminal against computer opponents"
  homepage "https://github.com/MikeshCZ/Term-Holdem"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/MikeshCZ/Term-Holdem/releases/download/v1.0.0/term-holdem-v1.0.0-macos-arm64.tar.gz"
      sha256 "aea46ef5d3304b66fd6162732e94835fb9efb6c8ef4b92cadc4b5b09915d0801"
    end

    on_intel do
      url "https://github.com/MikeshCZ/Term-Holdem/releases/download/v1.0.0/term-holdem-v1.0.0-macos-x86_64.tar.gz"
      sha256 "0b3731b8c3f865fea771ad890d17f9f6194eb89d5aeffc26442df93f77ea131a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MikeshCZ/Term-Holdem/releases/download/v1.0.0/term-holdem-v1.0.0-linux-arm64.tar.gz"
      sha256 "dc22140a8bdccda58880fd684f135eaff45d600fa387332abb30b299571240af"
    end

    on_intel do
      url "https://github.com/MikeshCZ/Term-Holdem/releases/download/v1.0.0/term-holdem-v1.0.0-linux-x86_64.tar.gz"
      sha256 "672b98556ba09b78b173f2fd2808ceef2fa91fc68b6924c8566fa9be34dc94a2"
    end
  end

  def install
    bin.install "term-holdem"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-holdem --version")
  end
end
