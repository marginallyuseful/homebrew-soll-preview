class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.47c3ca8d"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-47c3ca8d/soll-pr-148-macos-arm64"
    sha256 "3fbc8697ebc8fb7f9395ad911e499f6259506cc8e8c6e0ac901e6fa60fd5cee8"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-47c3ca8d/soll-pr-148-linux-arm64"
      sha256 "4f9d8b3eca79213c063934510fec56293730479e4d1f1a3b7e1e02b10cc3c1c8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-47c3ca8d/soll-pr-148-linux-x64"
      sha256 "0fa191e942abd9efce974956e096b25752459a3984ecfcf037563d1ba12206a5"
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
