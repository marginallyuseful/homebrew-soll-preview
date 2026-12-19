class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.d67fdac3"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-d67fdac3/soll-pr-148-macos-arm64"
    sha256 "fa5538dfc8b8ac58c739e42555e8914f086e0669c9d4699460ae6d23ebf3196a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-d67fdac3/soll-pr-148-linux-arm64"
      sha256 "9a73fa4458a7457d924170c61ab64ad429e7a977f14c2a235af835246d08e474"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-d67fdac3/soll-pr-148-linux-x64"
      sha256 "dc18e5ec55dfa8cf5645275aa973035850c4d27421a948d2047bb534bd9a9132"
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
