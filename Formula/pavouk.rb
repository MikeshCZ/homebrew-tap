class Pavouk < Formula
  desc "Text-based web browser for the terminal"
  homepage "https://github.com/MikeshCZ/Pavouk"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/MikeshCZ/Pavouk/releases/download/v0.2.0/pavouk-v0.2.0-macos-arm64.tar.gz"
      sha256 "f10d5c27f19dbd8a5d5527da9c219c6700b742e72ce0714ff60e912cb99c5827"
    end

    on_intel do
      url "https://github.com/MikeshCZ/Pavouk/releases/download/v0.2.0/pavouk-v0.2.0-macos-x86_64.tar.gz"
      sha256 "0378ce30f5e6a294f272fdd847fe55ca6e253fc37101153a94a5fa26f0d9fae1"
    end
  end

  on_linux do
    depends_on "patchelf" => :build
    depends_on "openssl@3"

    on_arm do
      url "https://github.com/MikeshCZ/Pavouk/releases/download/v0.2.0/pavouk-v0.2.0-linux-arm64.tar.gz"
      sha256 "4004f62d09ed733e64de9782097a048a76402348303e090ad130da64dbe1df6c"
    end

    on_intel do
      url "https://github.com/MikeshCZ/Pavouk/releases/download/v0.2.0/pavouk-v0.2.0-linux-x86_64.tar.gz"
      sha256 "b5a4b57c9479580fd7163cbf83aed1c62104b297b4b620e936abc978a7e8ac86"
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
