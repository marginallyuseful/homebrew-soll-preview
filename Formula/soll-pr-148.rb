class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.b571f7f3"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-b571f7f3/soll-pr-148-macos-arm64"
    sha256 "1922e8a7ccf59e913bd11b37cf64120e610e939c8eec100d53fdb961542c05fa"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-b571f7f3/soll-pr-148-linux-arm64"
      sha256 "84b0982a98033262b6d90ebc10b3696eff155e1088c7f5c33fe3690e02e53114"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-b571f7f3/soll-pr-148-linux-x64"
      sha256 "2d2ef80b6177cf7ea7a2069ce16491a2d74cba6664356f2029adbf62760e562f"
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
