class Pavouk < Formula
  desc "Text-based web browser for the terminal"
  homepage "https://github.com/MikeshCZ/Pavouk"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/MikeshCZ/Pavouk/releases/download/v0.3.0/pavouk-v0.3.0-macos-arm64.tar.gz"
      sha256 "7e0760ace4b5ff9457c83fbdcc0bd49b1f50e295a69db6c1fe663debb892d377"
    end

    on_intel do
      url "https://github.com/MikeshCZ/Pavouk/releases/download/v0.3.0/pavouk-v0.3.0-macos-x86_64.tar.gz"
      sha256 "bdc4c631f6d902d364ad9f8cd71a97064b72f4446f46da177fb8100aa2ff0bb1"
    end
  end

  on_linux do
    depends_on "patchelf" => :build
    depends_on "openssl@3"

    on_arm do
      url "https://github.com/MikeshCZ/Pavouk/releases/download/v0.3.0/pavouk-v0.3.0-linux-arm64.tar.gz"
      sha256 "7c98b3f38b3a93aaa8b5b31c1c6850a1d5414017cb32d5480af494f6071389aa"
    end

    on_intel do
      url "https://github.com/MikeshCZ/Pavouk/releases/download/v0.3.0/pavouk-v0.3.0-linux-x86_64.tar.gz"
      sha256 "b1f47cd7387dd4be498d0dcdbbaaf88bb391d5924fdc132255c5f4f4f6a4729d"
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
