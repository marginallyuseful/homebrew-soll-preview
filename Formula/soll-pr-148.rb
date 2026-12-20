class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.7776bdac"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-7776bdac/soll-pr-148-macos-arm64"
    sha256 "fadc9ca9270c6c651f1ca0dd2e4656668f672edef3976f2c5fbc1b891bbc3682"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-7776bdac/soll-pr-148-linux-arm64"
      sha256 "c2b0bf1f0a746f8fe907a36a9e4e71784cc3d6497340dd6a92c6649c13c8ab91"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-7776bdac/soll-pr-148-linux-x64"
      sha256 "ab0dd99790dc93720d215096f3edddd60a2b83d6a93409b22ba5d524c77f285d"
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
