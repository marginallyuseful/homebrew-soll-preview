class SollPr210 < Formula
  desc "Soll preview build (PR #210)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.210.9edeca8b"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-210-9edeca8b/soll-pr-210-macos-arm64"
    sha256 "7ee32659dfb43db9b526ee9eef54d026a8d330b23c7985f0a518aa20407d8016"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-210-9edeca8b/soll-pr-210-linux-arm64"
      sha256 "cac335afcb2a00459e1751186d59519fbf6f510a0881f2053aac80083e257dae"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-210-9edeca8b/soll-pr-210-linux-x64"
      sha256 "bdcdf74a1bc2c0354bea9fcffb8235d964ac49cab01e6d5a13f37bc0be21224f"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-210"
  end

  def caveats
    <<~EOS
      Experimental build from PR #210.
      Do not use in production. The binary is installed as
      `soll-pr-210` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-210", "--help"
  end
end
