class SollPr202 < Formula
  desc "Soll preview build (PR #202)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.202.fe3cb865"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-202-fe3cb865/soll-pr-202-macos-arm64"
    sha256 "a2f92a4e8247a88a7657ee527581eca3f25a1d4a4f2b2cd7f83f1bbdf31ab9f8"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-202-fe3cb865/soll-pr-202-linux-arm64"
      sha256 "7436d89bdd100ebd6dc884baac4a5b0c8d369b7c72a13729ce5bf713b20d6d41"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-202-fe3cb865/soll-pr-202-linux-x64"
      sha256 "5c03a4b1473431dcdb46bd98a40b8ec9282314a0a2e2401d6c5d58afd92cceb6"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-202"
  end

  def caveats
    <<~EOS
      Experimental build from PR #202.
      Do not use in production. The binary is installed as
      `soll-pr-202` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-202", "--help"
  end
end
