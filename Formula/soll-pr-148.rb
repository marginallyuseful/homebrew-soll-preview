class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.ff8fabb1"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-ff8fabb1/soll-pr-148-macos-arm64"
    sha256 "d81aacc37c063e5d45f0ce6c2884d19336501429c1808a716d62a90e43fb9d06"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-ff8fabb1/soll-pr-148-linux-arm64"
      sha256 "a800ad3fce5dfc796dea6d8a01a82baaed828b1083d2edfa0077f7e87f40eb0e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-ff8fabb1/soll-pr-148-linux-x64"
      sha256 "c9062d0dca8f11970e8b11f7dce295cc82ca61d0bf5f863cbc3e85b1041e5b35"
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
