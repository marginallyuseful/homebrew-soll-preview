class SollPr203 < Formula
  desc "Soll preview build (PR #203)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.203.feadb18f"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-203-feadb18f/soll-pr-203-macos-arm64"
    sha256 "5e0f1641276c87420657e15244cecd75797252bc6ac5e63c456b524b72469d3c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-203-feadb18f/soll-pr-203-linux-arm64"
      sha256 "22e37b32943bb902f101812eb4eb749f6f579e539214c0d6d0cfe93cd3b26a67"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-203-feadb18f/soll-pr-203-linux-x64"
      sha256 "5ce2b945ecb3c5a0d5a889ef8f04b88efbd38ff99c66e7d3170937358cc94635"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-203"
  end

  def caveats
    <<~EOS
      Experimental build from PR #203.
      Do not use in production. The binary is installed as
      `soll-pr-203` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-203", "--help"
  end
end
