class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.ecdfcc57"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-ecdfcc57/soll-pr-148-macos-arm64"
    sha256 "e63fb40585066c7ba8ee1cdf0ff8db500e1861fa8c8c5f9435c53ac892a8f1b1"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-ecdfcc57/soll-pr-148-linux-arm64"
      sha256 "afb5ff32ed9b3744d368e2af4b15c5978e8795ff0f9c55d04bc1ee875b6ee001"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-ecdfcc57/soll-pr-148-linux-x64"
      sha256 "dd2817203bd21b4c13d44f6bf9b28d5543169efa3a14958faa08253ec9e30611"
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
