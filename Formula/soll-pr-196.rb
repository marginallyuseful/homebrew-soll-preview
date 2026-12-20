class SollPr196 < Formula
  desc "Soll preview build (PR #196)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.196.00707b3b"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-196-00707b3b/soll-pr-196-macos-arm64"
    sha256 "8f44ae24adcfa6676d2dfd98aa2bcd9e184ff43f5f576441ce77c6637e499434"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-196-00707b3b/soll-pr-196-linux-arm64"
      sha256 "01c61e9d88966cae2322d797f361f65746e5bcaf061acb178de63c489aee5466"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-196-00707b3b/soll-pr-196-linux-x64"
      sha256 "d2dc6bf2ca4dd799a23275e7718ce6f6775e62d20037a874e103df9150c392be"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-196"
  end

  def caveats
    <<~EOS
      Experimental build from PR #196.
      Do not use in production. The binary is installed as
      `soll-pr-196` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-196", "--help"
  end
end
