class SollPr259 < Formula
  desc "Soll preview build (PR #259)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.259.82f08946"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-259-82f08946/soll-pr-259-macos-arm64"
    sha256 "29c44e7d7f57831e8d44fb7d813c419f3ebc32d3986be57bb66acaaa2cbead06"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-259-82f08946/soll-pr-259-linux-arm64"
      sha256 "6e321ff2d2d78b4a54ceb22467d6dd4a658710350914aa972aa620a66897bd3a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-259-82f08946/soll-pr-259-linux-x64"
      sha256 "6a054ef68b8a24701d0e33f1a86bbaf46c847a91a9f5c76af1a189584919bdec"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-259"
  end

  def caveats
    <<~EOS
      Experimental build from PR #259.
      Do not use in production. The binary is installed as
      `soll-pr-259` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-259", "--help"
  end
end
