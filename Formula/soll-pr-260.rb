class SollPr260 < Formula
  desc "Soll preview build (PR #260)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.260.7dfe8927"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-260-7dfe8927/soll-pr-260-macos-arm64"
    sha256 "78631c7f5579e68152ca8879608bcfaba2196b1f8780e3a509160a7aaa7b571e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-260-7dfe8927/soll-pr-260-linux-arm64"
      sha256 "b393efedd6bd8cf6f7176d1930d6904658a8eeb9b5459dbd030aa96ca08ad269"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-260-7dfe8927/soll-pr-260-linux-x64"
      sha256 "50dc1adb149bb371484293d9e5b8673de820aac5a24c4e878cc9a7778ec7d1c7"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-260"
  end

  def caveats
    <<~EOS
      Experimental build from PR #260.
      Do not use in production. The binary is installed as
      `soll-pr-260` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-260", "--help"
  end
end
