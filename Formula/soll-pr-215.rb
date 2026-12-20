class SollPr215 < Formula
  desc "Soll preview build (PR #215)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.215.651142d6"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-215-651142d6/soll-pr-215-macos-arm64"
    sha256 "4beb60cf49402a671685721345e67a9be8c32601b72fc334c1e836c94399d82b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-215-651142d6/soll-pr-215-linux-arm64"
      sha256 "cb83de96a5c581759a1685baef410df0f20d6e27950ee8da643bd9bec1610cf1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-215-651142d6/soll-pr-215-linux-x64"
      sha256 "33d17fd243629ab3a554be0addd3a27269f31e1778f98b986e0663aa7624891f"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-215"
  end

  def caveats
    <<~EOS
      Experimental build from PR #215.
      Do not use in production. The binary is installed as
      `soll-pr-215` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-215", "--help"
  end
end
