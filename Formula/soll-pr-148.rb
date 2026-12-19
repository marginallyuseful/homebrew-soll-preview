class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.f0686ea1"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-f0686ea1/soll-pr-148-macos-arm64"
    sha256 "9a1c081c56e80b8eabf48971344b71d35fc21246b0bdb49cb19d4186d7293966"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-f0686ea1/soll-pr-148-linux-arm64"
      sha256 "0c031f7449184ece04e494320447377e20a0a0ca656aa2dc8b26bfe7626506d3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-f0686ea1/soll-pr-148-linux-x64"
      sha256 "b884c910977a91a3767902f2cebc80cd408105f156b915b363b3673407daa509"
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
