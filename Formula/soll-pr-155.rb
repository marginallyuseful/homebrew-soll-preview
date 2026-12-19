class SollPr155 < Formula
  desc "Soll preview build (PR #155)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.155.3aeda839"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-155-3aeda839/soll-pr-155-macos-arm64"
    sha256 "83e5a73cddd8c53b4dbd20e60b5ea1af9fd97f55bab4e00fa9c6abb52e900184"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-155-3aeda839/soll-pr-155-linux-arm64"
      sha256 "0d5fcc6d59d620cb6855d387815fde9ee0c0b44c1ea0cc0e6658b922daf88440"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-155-3aeda839/soll-pr-155-linux-x64"
      sha256 "0dd03dbd0ab78771194044fc352705e677eed587fe614f7c4583770a6087faa6"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-155"
  end

  def caveats
    <<~EOS
      Experimental build from PR #155.
      Do not use in production. The binary is installed as
      `soll-pr-155` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-155", "--help"
  end
end
