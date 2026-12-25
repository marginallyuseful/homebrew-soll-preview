class SollPr263 < Formula
  desc "Soll preview build (PR #263)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.263.33e35518"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-33e35518/soll-pr-263-macos-arm64"
    sha256 "05dcdfcf2cb1ca5eab1544e71d7c585a1c8bad820bc498e15651c7fff011de13"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-33e35518/soll-pr-263-linux-arm64"
      sha256 "93fa03a9115da3be7067fdb43dc324078cedbbe002533b78efa2f496e56bb99d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-33e35518/soll-pr-263-linux-x64"
      sha256 "64f209fa50871788f3f99c534b132f508e22c2a1e5adb8e5270603214f92a77e"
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
