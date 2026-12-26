class SollPr313 < Formula
  desc "Soll preview build (PR #313)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.313.94c42667"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-313-94c42667/soll-pr-313-macos-arm64"
    sha256 "8207f081693a886f842258b2e11c706df9f23f83ff117b652d2f018eec82acf7"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-313-94c42667/soll-pr-313-linux-arm64"
      sha256 "72d4f28167c828bcbb371691b39687004ddcefd3de9e62c17bf7e7a5a523521b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-313-94c42667/soll-pr-313-linux-x64"
      sha256 "fe80fa69f62aedf4a149018ff274aca7155ad68f006aeedeb5727068eb8054c9"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-313"
  end

  def caveats
    <<~EOS
      Experimental build from PR #313.
      Do not use in production. The binary is installed as
      `soll-pr-313` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-313", "--help"
  end
end
