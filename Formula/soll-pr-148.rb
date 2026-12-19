class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.576e87bf"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-576e87bf/soll-pr-148-macos-arm64"
    sha256 "b1dbb2d754e89a73169c0dc301a7fec04d8d5c5dd92932dc9ed63b6557846a10"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-576e87bf/soll-pr-148-linux-arm64"
      sha256 "0a3f83d372e4c7af9748e4558830b36f3ce344bde7b4e3ebb54fd56a018f1688"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-576e87bf/soll-pr-148-linux-x64"
      sha256 "20f68310d4d9b5ffd998f5211012065277dad3e06a22df0d5f3143f7af222642"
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
