class SollPr138 < Formula
  desc "Soll preview build (PR #138)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.138.8a56343d"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-138-8a56343d/soll-pr-138-macos-arm64"
    sha256 "6a0508258eb30ba73312ca0c641fa410a57fe20d6f9acdad77dd2cb7e9222341"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-138-8a56343d/soll-pr-138-linux-arm64"
      sha256 "8d9c2789034c1b216abeb5c45652b1b13291eaae7c795c841426bba451a02418"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-138-8a56343d/soll-pr-138-linux-x64"
      sha256 "21530d881799c3447f4e039aa192b57a143c00374929563bce816b713a14751d"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-138"
  end

  def caveats
    <<~EOS
      Experimental build from PR #138.
      Do not use in production. The binary is installed as
      `soll-pr-138` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-138", "--help"
  end
end
