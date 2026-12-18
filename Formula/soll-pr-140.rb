class SollPr140 < Formula
  desc "Soll preview build (PR #140)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.140.1231bf56"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-140-1231bf56/soll-pr-140-macos-arm64"
    sha256 "4e9ff03f00e8a0978a12dd42fb48a1a340e604c3950b6d228ffa3bb91ef75dc5"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-140-1231bf56/soll-pr-140-linux-arm64"
      sha256 "9c14eeeaefc90c6d5dfa295cab2ba4e970cafd56b9d11cc33929b3c6b3b58d98"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-140-1231bf56/soll-pr-140-linux-x64"
      sha256 "f32f05f5d0a3f318fecb2b44e155c85d030a2d0ddde7fb84eb3fc50b4f6fb22f"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-140"
  end

  def caveats
    <<~EOS
      Experimental build from PR #140.
      Do not use in production. The binary is installed as
      `soll-pr-140` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-140", "--help"
  end
end
