class SollPr143 < Formula
  desc "Soll preview build (PR #143)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.143.d4ad52d0"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-d4ad52d0/soll-pr-143-macos-arm64"
    sha256 "5d4550b5de7fde02de887140fa070adf41131f5765fa059fd08f6906a3c23998"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-d4ad52d0/soll-pr-143-linux-arm64"
      sha256 "73484b0b49c0fbdefd15dc52bdffba203d7c1f8746d23954bb1663133966a693"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-d4ad52d0/soll-pr-143-linux-x64"
      sha256 "c5f91896c93f3c08651ea2e973fea44b789911a1c613d18298dc29817f3eca46"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-143"
  end

  def caveats
    <<~EOS
      Experimental build from PR #143.
      Do not use in production. The binary is installed as
      `soll-pr-143` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-143", "--help"
  end
end
