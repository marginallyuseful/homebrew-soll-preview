class SollPr263 < Formula
  desc "Soll preview build (PR #263)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.263.bb1b1277"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-bb1b1277/soll-pr-263-macos-arm64"
    sha256 "63d05bbf85fa404482d96eb439641cf3b4a966e0f7c6266294febe8c9173ceb1"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-bb1b1277/soll-pr-263-linux-arm64"
      sha256 "00d76a4e766862f5ec6797cfaf40003fe1f518a6357fcc3c5c007d7a93558d94"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-bb1b1277/soll-pr-263-linux-x64"
      sha256 "28572961ac4bb3d2cd158d5b109fe32ca60d6bb57f711f3b3009558b2d54f56b"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-263"
  end

  def caveats
    <<~EOS
      Experimental build from PR #263.
      Do not use in production. The binary is installed as
      `soll-pr-263` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-263", "--help"
  end
end
