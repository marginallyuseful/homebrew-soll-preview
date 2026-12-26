class SollPr275 < Formula
  desc "Soll preview build (PR #275)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.275.f03d0c03"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-275-f03d0c03/soll-pr-275-macos-arm64"
    sha256 "835ac9eee9b2c3d8d359bb2fd70a03d819d8dd868019689ca9cca1312b0e47c1"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-275-f03d0c03/soll-pr-275-linux-arm64"
      sha256 "6b2724c999f5a87075b1064507edee751c47b0e55f6915a9871a386e4623f589"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-275-f03d0c03/soll-pr-275-linux-x64"
      sha256 "5c23c0940f51fa902e277550473648b1b670446a2f4628c5d5ce9c4073b3eb37"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-275"
  end

  def caveats
    <<~EOS
      Experimental build from PR #275.
      Do not use in production. The binary is installed as
      `soll-pr-275` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-275", "--help"
  end
end
