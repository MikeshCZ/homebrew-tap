class Pavouk < Formula
  desc "Text-based web browser for the terminal"
  homepage "https://github.com/MikeshCZ/Pavouk"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/MikeshCZ/Pavouk/releases/download/v0.2.1/pavouk-v0.2.1-macos-arm64.tar.gz"
      sha256 "63b7d33f463e65b9135bfa782319e2636017d182fdc4bcec18732e93389103a7"
    end

    on_intel do
      url "https://github.com/MikeshCZ/Pavouk/releases/download/v0.2.1/pavouk-v0.2.1-macos-x86_64.tar.gz"
      sha256 "72d9842ae0f49a970ff6cbed5e0c3bfb74e353712eb7f185c0018855000add4a"
    end
  end

  on_linux do
    depends_on "patchelf" => :build
    depends_on "openssl@3"

    on_arm do
      url "https://github.com/MikeshCZ/Pavouk/releases/download/v0.2.1/pavouk-v0.2.1-linux-arm64.tar.gz"
      sha256 "02fd0f5ae86b03bb50e5ee59b306a07e05109c4e67c11d67044031998e1e751f"
    end

    on_intel do
      url "https://github.com/MikeshCZ/Pavouk/releases/download/v0.2.1/pavouk-v0.2.1-linux-x86_64.tar.gz"
      sha256 "f6aecda66166ba313b7768e930d5aa38a4504f3ecb0dc0b1305ac732bc3979f3"
    end
  end

  def install
    bin.install "pavouk"
    return unless OS.linux?

    # The prebuilt binary only searches system paths, so point it to Homebrew's OpenSSL.
    system "patchelf", "--set-rpath", formula_opt_lib("openssl@3"), bin/"pavouk"
  end

  def caveats
    firefox = if OS.mac?
      "brew install --cask firefox"
    else
      "install Firefox using your distribution's package manager"
    end

    <<~EOS
      Optional dependencies for audio, video and PDF documents in the terminal:
        brew install mpv tdf

      Optional dependencies for YouTube videos (also require mpv):
        brew install yt-dlp deno

      Optional dependency for pages that require JavaScript:
        #{firefox}
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pavouk --version")

    (testpath/"test.html").write "<p>Hello from Pavouk</p>"
    assert_match "Hello from Pavouk", shell_output("#{bin}/pavouk --dump test.html")
  end
end
