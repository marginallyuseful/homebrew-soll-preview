class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.e60f5fca"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-e60f5fca/soll-pr-148-macos-arm64"
    sha256 "9f824626d4da631a710a25b28c292cbef51cae3ab4425346afa9f9a096c34b2d"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-e60f5fca/soll-pr-148-linux-arm64"
      sha256 "6bca6e38c80854736dde59fc6c48e2e6dec2c8f86e770d55a7a33fdd043bbb05"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-e60f5fca/soll-pr-148-linux-x64"
      sha256 "80c6bc2a766a2c21fb1c927dddab7bc7cd37c0b31f67a5b1ec2769b3ae35e26f"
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
