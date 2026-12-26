class SollPr288 < Formula
  desc "Soll preview build (PR #288)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.288.bef9f651"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-288-bef9f651/soll-pr-288-macos-arm64"
    sha256 "7525cbd604e7ada5da51a6e1ab095570df158d4edd223aff09dac3c5b0c51928"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-288-bef9f651/soll-pr-288-linux-arm64"
      sha256 "e646e0d5b84e884aeaeb1a272868702c1f6b699bfe8ad613ed7610bb565e5fed"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-288-bef9f651/soll-pr-288-linux-x64"
      sha256 "64fbcc9094888679e5207ba2c359781de2c73bffb1dfaced51fc0b97308fe482"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-288"
  end

  def caveats
    <<~EOS
      Experimental build from PR #288.
      Do not use in production. The binary is installed as
      `soll-pr-288` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-288", "--help"
  end
end
