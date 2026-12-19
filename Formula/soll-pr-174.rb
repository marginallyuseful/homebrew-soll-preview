class SollPr174 < Formula
  desc "Soll preview build (PR #174)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.174.d6c2aed7"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-174-d6c2aed7/soll-pr-174-macos-arm64"
    sha256 "9711c86c8a33c6c6fc31c81a8b6c3e7d758626cfd010874d0957455ad4efbc92"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-174-d6c2aed7/soll-pr-174-linux-arm64"
      sha256 "0df10778ea239d456fd23d95fec5aa127056b980d8de4fd746404a31fed2ea23"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-174-d6c2aed7/soll-pr-174-linux-x64"
      sha256 "016cce1b94835adeec1a369110ea6a0935a4e850f7089e9cdc821e36bdaebc96"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-174"
  end

  def caveats
    <<~EOS
      Experimental build from PR #174.
      Do not use in production. The binary is installed as
      `soll-pr-174` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-174", "--help"
  end
end
