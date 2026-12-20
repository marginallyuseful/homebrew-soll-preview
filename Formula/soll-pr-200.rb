class SollPr200 < Formula
  desc "Soll preview build (PR #200)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.200.e316fd06"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-200-e316fd06/soll-pr-200-macos-arm64"
    sha256 "ee3453bcb05d216b4d3499ef588860c2b2a757961ad415aea58285417063d2a0"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-200-e316fd06/soll-pr-200-linux-arm64"
      sha256 "3853aa84f27dd720936a33a93187e0ac2243a25ccec67118d907de0639fb17b9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-200-e316fd06/soll-pr-200-linux-x64"
      sha256 "1f04f3bee715f9e698d6c199ca9b264b996473304244a93cca5ccce39346213e"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-200"
  end

  def caveats
    <<~EOS
      Experimental build from PR #200.
      Do not use in production. The binary is installed as
      `soll-pr-200` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-200", "--help"
  end
end
