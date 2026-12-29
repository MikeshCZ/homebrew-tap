class Pavouk < Formula
  desc "Text-based web browser for the terminal"
  homepage "https://github.com/MikeshCZ/Pavouk"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/MikeshCZ/Pavouk/releases/download/v0.1.0/pavouk-v0.1.0-macos-arm64.tar.gz"
      sha256 "968bbca16b5cdd74e78060e3597bfee383ef844acfddf0bc198e16b5d751541d"
    end

    on_intel do
      url "https://github.com/MikeshCZ/Pavouk/releases/download/v0.1.0/pavouk-v0.1.0-macos-x86_64.tar.gz"
      sha256 "45e24001c2beb39107b732ae0c50c8fdc7abca5f1097bc491c7aaf15c7498fe6"
    end
  end

  on_linux do
    depends_on "patchelf" => :build
    depends_on "openssl@3"

    on_arm do
      url "https://github.com/MikeshCZ/Pavouk/releases/download/v0.1.0/pavouk-v0.1.0-linux-arm64.tar.gz"
      sha256 "14252428d6fd347e7170cfd47d0b7fc00a71446096b7dbe40f35001b5103047c"
    end

    on_intel do
      url "https://github.com/MikeshCZ/Pavouk/releases/download/v0.1.0/pavouk-v0.1.0-linux-x86_64.tar.gz"
      sha256 "e86b087404badd200306fce72d015e960e08e6c836be787d818ff2b502d44fef"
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
