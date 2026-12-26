class SollPr310 < Formula
  desc "Soll preview build (PR #310)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.310.690fe7f2"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-310-690fe7f2/soll-pr-310-macos-arm64"
    sha256 "a7d028851712486580b26b3d63168a71dc7e90bb60777a21d9a9de3d8b2ecb69"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-310-690fe7f2/soll-pr-310-linux-arm64"
      sha256 "5ba057c315c3a82e0316c67ee11cde2d952dd332fb49c84b09191382494f57b3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-310-690fe7f2/soll-pr-310-linux-x64"
      sha256 "ee9d3ba489393d1cdb796665d5c4f027fcfccc655a5cb912ca907e47582e5c5d"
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
