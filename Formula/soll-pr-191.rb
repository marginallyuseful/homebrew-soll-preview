class SollPr191 < Formula
  desc "Soll preview build (PR #191)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.191.5d4db968"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-191-5d4db968/soll-pr-191-macos-arm64"
    sha256 "0a72c3f7fbc5c67f62e6f04ff3409350e3f2fd76de2673bd604a8ea6a2f4862a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-191-5d4db968/soll-pr-191-linux-arm64"
      sha256 "b2d647aed1d69ccb3ad148851f0e53fce614a3f307a56c5ec0056a4373bea2f7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-191-5d4db968/soll-pr-191-linux-x64"
      sha256 "c64d5d5cd24e9ef4f403960738f384f67098c41ce6996d4a94d9dfb486acf665"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-191"
  end

  def caveats
    <<~EOS
      Experimental build from PR #191.
      Do not use in production. The binary is installed as
      `soll-pr-191` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-191", "--help"
  end
end
