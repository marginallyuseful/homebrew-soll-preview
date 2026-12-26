class SollPr300 < Formula
  desc "Soll preview build (PR #300)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.300.3e9b7ca9"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-300-3e9b7ca9/soll-pr-300-macos-arm64"
    sha256 "06fca8518a275f9cb566d5e1804efd8afec38cd2af73028d6be0be9dfb94b14b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-300-3e9b7ca9/soll-pr-300-linux-arm64"
      sha256 "87c623c151850b84ec2a0d65ca70c69b195111959be694e5814b1a27af9b66a0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-300-3e9b7ca9/soll-pr-300-linux-x64"
      sha256 "5b8c5cc2e3b760d266890f292e35c09350eeb7b3650f15de7b4afc2a6b182bda"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-300"
  end

  def caveats
    <<~EOS
      Experimental build from PR #300.
      Do not use in production. The binary is installed as
      `soll-pr-300` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-300", "--help"
  end
end
