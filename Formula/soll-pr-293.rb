class SollPr293 < Formula
  desc "Soll preview build (PR #293)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.293.77f10836"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-293-77f10836/soll-pr-293-macos-arm64"
    sha256 "fd288c5472c5bc93756c6df6796d74c40e8bc78762700efec18870680ce2b2d7"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-293-77f10836/soll-pr-293-linux-arm64"
      sha256 "9f8911ad8015ab9b6c3f7565fc8272dae736486f1e30339fb13261aece89b18a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-293-77f10836/soll-pr-293-linux-x64"
      sha256 "29982c82fde5b4ee5e9058c085f1a8d17293fee8b1b2ca44f31c77a8f6ace119"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-293"
  end

  def caveats
    <<~EOS
      Experimental build from PR #293.
      Do not use in production. The binary is installed as
      `soll-pr-293` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-293", "--help"
  end
end
