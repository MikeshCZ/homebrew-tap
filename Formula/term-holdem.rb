class TermHoldem < Formula
  desc "Texas Hold'em poker in the terminal against computer opponents"
  homepage "https://github.com/MikeshCZ/Term-Holdem"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/MikeshCZ/Term-Holdem/releases/download/v1.3.0/term-holdem-v1.3.0-macos-arm64.tar.gz"
      sha256 "bc4336ea474ee66826b420a00370cdc2ecf0080a3d59c2055a879660c1c124c3"
    end

    on_intel do
      url "https://github.com/MikeshCZ/Term-Holdem/releases/download/v1.3.0/term-holdem-v1.3.0-macos-x86_64.tar.gz"
      sha256 "f294844f683d6b6ec7c4bb7e295016bcabab64285c60f97aea32d9845b85d7c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MikeshCZ/Term-Holdem/releases/download/v1.3.0/term-holdem-v1.3.0-linux-arm64.tar.gz"
      sha256 "ebd07033375d1e44d37d0a648112904886a24abec72ee4731f72a6da81f36ff5"
    end

    on_intel do
      url "https://github.com/MikeshCZ/Term-Holdem/releases/download/v1.3.0/term-holdem-v1.3.0-linux-x86_64.tar.gz"
      sha256 "085dd0415b0eccfc586741e8426d568802303cc77b176516196b69af3d58d611"
    end
  end

  def install
    bin.install "term-holdem"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-holdem --version")
  end
end
