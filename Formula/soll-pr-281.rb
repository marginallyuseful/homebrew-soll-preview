class SollPr281 < Formula
  desc "Soll preview build (PR #281)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.281.723a1833"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-281-723a1833/soll-pr-281-macos-arm64"
    sha256 "a674a49a5fcbc49c0d4d7e2578b0e5740b67f0d7e4605b2cd03f901c5aa7f6cd"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-281-723a1833/soll-pr-281-linux-arm64"
      sha256 "00954272c0e77ed2cfc60c7dd6579e49665e504e925bde338596350b8e2f1f8c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-281-723a1833/soll-pr-281-linux-x64"
      sha256 "b2c8155031bc0faf2b0ad17421f1a91e24df665205a2e93195d3d3700bd26d33"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-281"
  end

  def caveats
    <<~EOS
      Experimental build from PR #281.
      Do not use in production. The binary is installed as
      `soll-pr-281` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-281", "--help"
  end
end
