class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.6434d416"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-6434d416/soll-pr-148-macos-arm64"
    sha256 "86d88550491611752ebdafe779e35c720d0d927f9a78094a8fbc916b55f19233"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-6434d416/soll-pr-148-linux-arm64"
      sha256 "980454417244f115f0187a5a4511218a06a188aa14fc7c1a25d86eebc790ccbc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-6434d416/soll-pr-148-linux-x64"
      sha256 "e38dc21e83a0fe411dcd92261f585735cf88e46a6772ce0a235ec4725c0152a3"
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
