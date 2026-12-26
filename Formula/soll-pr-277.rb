class SollPr277 < Formula
  desc "Soll preview build (PR #277)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.277.7184cd58"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-277-7184cd58/soll-pr-277-macos-arm64"
    sha256 "5eb3a345c46955faca56ec96a15b98dacad9c7431240d7c5602bc9e4c1c7c9f6"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-277-7184cd58/soll-pr-277-linux-arm64"
      sha256 "96634a8a2d8c4403eb978aa7e63d61b3eaf355e338c4d647752a054ce7049a33"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-277-7184cd58/soll-pr-277-linux-x64"
      sha256 "c604279638dca20639d7c6fbd402890eefde335c98ddc1f0d85baa5cdb8aa7a9"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-277"
  end

  def caveats
    <<~EOS
      Experimental build from PR #277.
      Do not use in production. The binary is installed as
      `soll-pr-277` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-277", "--help"
  end
end
