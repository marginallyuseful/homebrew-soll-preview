class SollPr143 < Formula
  desc "Soll preview build (PR #143)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.143.ae5beea9"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-ae5beea9/soll-pr-143-macos-arm64"
    sha256 "9b1979f6d50d134c71547ef5c5e75038c3873524873b049fdd9784be10783904"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-ae5beea9/soll-pr-143-linux-arm64"
      sha256 "77be5c0b464742121c5072d89b58bc316b0fef60ad3ca1990693dc1eb100e8b5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-ae5beea9/soll-pr-143-linux-x64"
      sha256 "f8bffcac4f6b8165d9959e15c310460309158b23538f777114c7ba3db6a317b8"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-143"
  end

  def caveats
    <<~EOS
      Experimental build from PR #143.
      Do not use in production. The binary is installed as
      `soll-pr-143` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-143", "--help"
  end
end
