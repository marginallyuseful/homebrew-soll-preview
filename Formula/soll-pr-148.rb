class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.b3e34acb"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-b3e34acb/soll-pr-148-macos-arm64"
    sha256 "991ea2546847eb482920ec0faf78c995ec8aeef0851d2f6651fda595ea450109"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-b3e34acb/soll-pr-148-linux-arm64"
      sha256 "31133cc3c68df501009f05f11161a21a4a06f9da5c773c99a4114469a64866d5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-b3e34acb/soll-pr-148-linux-x64"
      sha256 "20b52b50b5e22a0fda7591fc65c5dc0912c87ccbd6a0a82899e780122368c93b"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-148"
  end

  def caveats
    <<~EOS
      Experimental build from PR #148.
      Do not use in production. The binary is installed as
      `soll-pr-148` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-148", "--help"
  end
end
