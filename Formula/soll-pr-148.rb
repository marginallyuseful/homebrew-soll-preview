class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.7fe603cc"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-7fe603cc/soll-pr-148-macos-arm64"
    sha256 "126c384ad3194f80074632b1706ea68d3c5f5cab6061ecb7ffddaf36c1a72b73"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-7fe603cc/soll-pr-148-linux-arm64"
      sha256 "66c7d168b69752eda858912488897bef4634064bcd3cfa098dc55bbbd4c3b1f9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-7fe603cc/soll-pr-148-linux-x64"
      sha256 "ce67042dbee7757cca8e70cfe76c39fb0139d42c8fc67b4cee27a1748afbf279"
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
