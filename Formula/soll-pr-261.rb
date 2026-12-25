class SollPr261 < Formula
  desc "Soll preview build (PR #261)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.261.b611834a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-261-b611834a/soll-pr-261-macos-arm64"
    sha256 "1d9366d97b986e48414d7f8cd25389e6b050c7b4c2ba781d2684b62e12a65a54"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-261-b611834a/soll-pr-261-linux-arm64"
      sha256 "56b25494ab7259b5f8705f76c3a806c726e053a80f716dd25a9712bd851b14c5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-261-b611834a/soll-pr-261-linux-x64"
      sha256 "fc7636417304d6be41793d260d183d00f3076d80d2349d6164da0f507db766e4"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-261"
  end

  def caveats
    <<~EOS
      Experimental build from PR #261.
      Do not use in production. The binary is installed as
      `soll-pr-261` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-261", "--help"
  end
end
