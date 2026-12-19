class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.54188ec1"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-54188ec1/soll-pr-148-macos-arm64"
    sha256 "896fe339b7e25a643d497b3c5814d3412ae453a53cfafbf603c18b5130394d86"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-54188ec1/soll-pr-148-linux-arm64"
      sha256 "3b9e0bb2e37a1200bc3885cf9a87475b37b87a85634718720b6d0c1166730fae"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-54188ec1/soll-pr-148-linux-x64"
      sha256 "b7447544f58af1cc6eb374adfe0efb2fc716ee07e0d8f4b20f79b9b2dfa25bb4"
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
