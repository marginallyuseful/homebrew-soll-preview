class SollPr320 < Formula
  desc "Soll preview build (PR #320)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.320.7648cb37"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-320-7648cb37/soll-pr-320-macos-arm64"
    sha256 "4e23cfe687b73fb420dd93d66822745d1fc8bfb91a560e2011eac8a06ac74377"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-320-7648cb37/soll-pr-320-linux-arm64"
      sha256 "9bf78717ce948b060061a27b92d827cf2f4ae87c51dc45209030f69d80f297f7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-320-7648cb37/soll-pr-320-linux-x64"
      sha256 "9ea1ad743c553fdd30ea7587aaf2ccf376e6ae0c0874c1f3654e4479312a011a"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-320"
  end

  def caveats
    <<~EOS
      Experimental build from PR #320.
      Do not use in production. The binary is installed as
      `soll-pr-320` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-320", "--help"
  end
end
