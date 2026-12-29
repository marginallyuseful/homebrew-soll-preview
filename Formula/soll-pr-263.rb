class SollPr263 < Formula
  desc "Soll preview build (PR #263)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.263.171cd14c"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-171cd14c/soll-pr-263-macos-arm64"
    sha256 "6c555f6d802a4b20370c760246a6735e85a95585b8c0bff28dfbe892b7df7206"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-171cd14c/soll-pr-263-linux-arm64"
      sha256 "31832d06958862a36d96bee2165f1ab480f09eeef20541c2a2677779a0336f5f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-171cd14c/soll-pr-263-linux-x64"
      sha256 "98adecc74ee7d03360936a475680f9f31d3a5fb2d62dcb851ff0a24887b7d62c"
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
