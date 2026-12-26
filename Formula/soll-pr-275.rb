class SollPr275 < Formula
  desc "Soll preview build (PR #275)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.275.8a3c434d"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-275-8a3c434d/soll-pr-275-macos-arm64"
    sha256 "0667bcd297b4523bc8e0d823f5cc4e29339a58600965d8a572ce3dd8ebc253c7"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-275-8a3c434d/soll-pr-275-linux-arm64"
      sha256 "41aad0eff27080a1b0b509273a839f688d136654337e586c72d39dea5f966b5d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-275-8a3c434d/soll-pr-275-linux-x64"
      sha256 "d3a28f446f08d02aa0c0f783c537efdc391d014ad3178434a0c5a99d019c0373"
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
