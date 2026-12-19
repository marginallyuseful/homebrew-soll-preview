class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.7e0cd5c1"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-7e0cd5c1/soll-pr-148-macos-arm64"
    sha256 "d95485fd88792def6f8ae63bac78dc1853787188c7dd21a9a70472c6f7666637"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-7e0cd5c1/soll-pr-148-linux-arm64"
      sha256 "238ff03ea9f3ed4da7d75fb05870928fec669484d5880572ae9dc42fd0f593ce"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-7e0cd5c1/soll-pr-148-linux-x64"
      sha256 "e1f899330594b6ecf222f94ddf7e07703428b49b351c414a937cbd3cc618523e"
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
