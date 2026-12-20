class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.2472b27c"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-2472b27c/soll-pr-148-macos-arm64"
    sha256 "efaec424bbc6538df396e53b66a81cd662b7f778eaed55724b934a6da5eb1569"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-2472b27c/soll-pr-148-linux-arm64"
      sha256 "80ae6701f97c9b91eb22bd24ce40c5c0052369da408857b0b723333a08ec5c10"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-2472b27c/soll-pr-148-linux-x64"
      sha256 "d0076d0db896f6de619cac80f53f707749275df3ddc505552e76204102e313ab"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-148"
  end

  def caveats
    <<~EOS
      Experimental build from PR #148.
      Do not use in production. The binary is installed as
      `soll-pr-148` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-148", "--help"
  end
end
