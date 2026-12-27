class SollPr263 < Formula
  desc "Soll preview build (PR #263)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.263.283dd649"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-283dd649/soll-pr-263-macos-arm64"
    sha256 "08f83c190057adc37a61e67cb9939b3469d3e5f3fd31fb81abe80436f026953a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-283dd649/soll-pr-263-linux-arm64"
      sha256 "e69f7517f7919854b8543d5e4e6dadb902b8f4967a5ee8acaedb50f66277c768"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-283dd649/soll-pr-263-linux-x64"
      sha256 "4aed8e35780b9a3a99971646f052a1bd444c089507cb53000172f6c0943f7c24"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-263"
  end

  def caveats
    <<~EOS
      Experimental build from PR #263.
      Do not use in production. The binary is installed as
      `soll-pr-263` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-263", "--help"
  end
end
