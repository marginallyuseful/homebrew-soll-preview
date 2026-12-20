class SollPr211 < Formula
  desc "Soll preview build (PR #211)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.211.a83dd4c1"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-211-a83dd4c1/soll-pr-211-macos-arm64"
    sha256 "25479cc46afe758bdcbfa5b34dc90e6ae3e80ef51cfcfe72258a6105f1a17f9f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-211-a83dd4c1/soll-pr-211-linux-arm64"
      sha256 "f5b82ac7960d0dd550ef9919a89df40e190da8590e93603f48ef902ff97cdd05"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-211-a83dd4c1/soll-pr-211-linux-x64"
      sha256 "b9d735469413874ddc2d9df321fedffc9bffd9ed09020cffea896cbdd524d3b2"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-211"
  end

  def caveats
    <<~EOS
      Experimental build from PR #211.
      Do not use in production. The binary is installed as
      `soll-pr-211` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-211", "--help"
  end
end
