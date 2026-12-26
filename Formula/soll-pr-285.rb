class SollPr285 < Formula
  desc "Soll preview build (PR #285)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.285.7bc69e92"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-285-7bc69e92/soll-pr-285-macos-arm64"
    sha256 "08c161fb7282d4223e3d1492ff2d3e8c1e11e4adc31d14dc086e221abf0307e3"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-285-7bc69e92/soll-pr-285-linux-arm64"
      sha256 "5d5f16f43fb355ef0a30ac0ece68196bbc248284f441ae46beb9babb310312cd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-285-7bc69e92/soll-pr-285-linux-x64"
      sha256 "6c58e5cbd57c101fa0a7790ec67d25bf8b0588ad96bcbc1523dd193d152baf06"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-285"
  end

  def caveats
    <<~EOS
      Experimental build from PR #285.
      Do not use in production. The binary is installed as
      `soll-pr-285` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-285", "--help"
  end
end
