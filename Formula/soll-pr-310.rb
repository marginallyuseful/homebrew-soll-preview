class SollPr310 < Formula
  desc "Soll preview build (PR #310)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.310.3bacde71"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-310-3bacde71/soll-pr-310-macos-arm64"
    sha256 "bad881829aa243a37beea0853897d5eee7b2b82f6413aeca9f846217f4e23943"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-310-3bacde71/soll-pr-310-linux-arm64"
      sha256 "23c2ea285a5855c845ae793cbdb5114691988cc87c58959796d8fbd6fb76b9d1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-310-3bacde71/soll-pr-310-linux-x64"
      sha256 "35871adba59363a027f59d310a12551cf125692cf647d5157b0d46d76dde0cb3"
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
