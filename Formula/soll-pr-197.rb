class SollPr197 < Formula
  desc "Soll preview build (PR #197)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.197.279f88b4"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-197-279f88b4/soll-pr-197-macos-arm64"
    sha256 "2f5e46d04517809e0ec74b6ad79dd96623c04c9ea4a6d2f723fc0f22aeddba74"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-197-279f88b4/soll-pr-197-linux-arm64"
      sha256 "9d44b8018dbff9f426db9408e85ea007aedadc9df89a2677f1f5901b2006a26c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-197-279f88b4/soll-pr-197-linux-x64"
      sha256 "9224f6bcf9d5c4182bba4ebd3fe582d5c93efeff0037b4f5ac996ae8dadecfbe"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-197"
  end

  def caveats
    <<~EOS
      Experimental build from PR #197.
      Do not use in production. The binary is installed as
      `soll-pr-197` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-197", "--help"
  end
end
