class TermHoldem < Formula
  desc "Texas Hold'em poker in the terminal against computer opponents"
  homepage "https://github.com/MikeshCZ/Term-Holdem"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/MikeshCZ/Term-Holdem/releases/download/v1.2.0/term-holdem-v1.2.0-macos-arm64.tar.gz"
      sha256 "01af150e33ded8197a0c90e2e5149580ca490ee8a252049f1d100b79b1a7317c"
    end

    on_intel do
      url "https://github.com/MikeshCZ/Term-Holdem/releases/download/v1.2.0/term-holdem-v1.2.0-macos-x86_64.tar.gz"
      sha256 "17fe3b0f1ea62b94eca0870a712274148624d07caa8fce1fe363375624f4d6bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MikeshCZ/Term-Holdem/releases/download/v1.2.0/term-holdem-v1.2.0-linux-arm64.tar.gz"
      sha256 "629be9001c2723fb4e2798e4b0d3635bdb1ecfe3c238f8e04b773f1c1b9b0bcf"
    end

    on_intel do
      url "https://github.com/MikeshCZ/Term-Holdem/releases/download/v1.2.0/term-holdem-v1.2.0-linux-x86_64.tar.gz"
      sha256 "e7bfc150cb67aa44ea43890fea30ee7f801a6ead81eb912bd5b54c6d9b80e6b7"
    end
  end

  def install
    bin.install "term-holdem"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-holdem --version")
  end
end
