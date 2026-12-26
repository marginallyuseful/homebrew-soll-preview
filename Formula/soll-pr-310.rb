class SollPr310 < Formula
  desc "Soll preview build (PR #310)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.310.482af773"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-310-482af773/soll-pr-310-macos-arm64"
    sha256 "d556e83579c259604ffdc5a2261fd9793bdac7d2068ec78b72c973ea05e904aa"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-310-482af773/soll-pr-310-linux-arm64"
      sha256 "aaeb025ed1511d12d951bc7b82ddcfcb3397e29e27f06c8303a227cdca9ff2fd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-310-482af773/soll-pr-310-linux-x64"
      sha256 "5d0455b9741749d3c11e0b69f97bf7374702c258c44c32d5457e503d5de28860"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-310"
  end

  def caveats
    <<~EOS
      Experimental build from PR #310.
      Do not use in production. The binary is installed as
      `soll-pr-310` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-310", "--help"
  end
end
