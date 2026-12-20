class SollPr180 < Formula
  desc "Soll preview build (PR #180)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.180.4ff8f412"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-180-4ff8f412/soll-pr-180-macos-arm64"
    sha256 "9fd17f1b3a13a657bc8bcfb431de9bf12d9e71ae32fc7a41dd6f5e8d0f4abe3d"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-180-4ff8f412/soll-pr-180-linux-arm64"
      sha256 "cf06fb93e574a0c23f8ff24d4230d61c92e6743019ac3bd5cdc190dc292ad63f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-180-4ff8f412/soll-pr-180-linux-x64"
      sha256 "fbfd5d5bd6d64b07a5ec591558de66527d2a0be2910b5ff8104795cc08b88a21"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-180"
  end

  def caveats
    <<~EOS
      Experimental build from PR #180.
      Do not use in production. The binary is installed as
      `soll-pr-180` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-180", "--help"
  end
end
