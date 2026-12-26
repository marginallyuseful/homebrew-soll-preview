class SollPr297 < Formula
  desc "Soll preview build (PR #297)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.297.ef0f6a4d"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-297-ef0f6a4d/soll-pr-297-macos-arm64"
    sha256 "65663f10a26bcd0d3c8856d20334473d52a335741597b719d64a8fb717102d82"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-297-ef0f6a4d/soll-pr-297-linux-arm64"
      sha256 "f447bff1a475716f4064947acebbf5f85ac8e77f01b2e964871773642558bc92"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-297-ef0f6a4d/soll-pr-297-linux-x64"
      sha256 "7d5385a47ab4393f098830729aa9d08dfce74070e794f90cdf1ba5a5d5013330"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-297"
  end

  def caveats
    <<~EOS
      Experimental build from PR #297.
      Do not use in production. The binary is installed as
      `soll-pr-297` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-297", "--help"
  end
end
