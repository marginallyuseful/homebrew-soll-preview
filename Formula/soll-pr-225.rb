class SollPr225 < Formula
  desc "Soll preview build (PR #225)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.225.86a27f55"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-225-86a27f55/soll-pr-225-macos-arm64"
    sha256 "989ec342a1a3718faff7c4000b8b75b9642952ac268e280522e269eed0f17945"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-225-86a27f55/soll-pr-225-linux-arm64"
      sha256 "ee624144ce349771fa582062ba4a5ed03bbf3a10b148c1903478e34299e0e50e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-225-86a27f55/soll-pr-225-linux-x64"
      sha256 "9f17b14969a68d80e1eb2af539ac5d9275b340435a58f0114dbb81adbb9a2d1b"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-225"
  end

  def caveats
    <<~EOS
      Experimental build from PR #225.
      Do not use in production. The binary is installed as
      `soll-pr-225` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-225", "--help"
  end
end
