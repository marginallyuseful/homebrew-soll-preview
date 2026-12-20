class SollPr198 < Formula
  desc "Soll preview build (PR #198)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.198.a25b24bf"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-198-a25b24bf/soll-pr-198-macos-arm64"
    sha256 "0f242d7f345d687e44b67854c30f1a454603a643e8121afd589ddb11dfdf7a71"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-198-a25b24bf/soll-pr-198-linux-arm64"
      sha256 "7214ccd7e05e05d0c6b48f05a812ecc50c5061a45293e14a37204601091cf762"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-198-a25b24bf/soll-pr-198-linux-x64"
      sha256 "1d5277ed09c02ae1e3153269bbd40496b05d929207606de7f9b9923c7ee9e393"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-198"
  end

  def caveats
    <<~EOS
      Experimental build from PR #198.
      Do not use in production. The binary is installed as
      `soll-pr-198` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-198", "--help"
  end
end
