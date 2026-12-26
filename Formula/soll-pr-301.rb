class SollPr301 < Formula
  desc "Soll preview build (PR #301)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.301.50d73fb6"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-301-50d73fb6/soll-pr-301-macos-arm64"
    sha256 "7f88cd3adb69028af0f773ab427c66137eb66c6d70d8745a80f8248fad9ded1b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-301-50d73fb6/soll-pr-301-linux-arm64"
      sha256 "25dc24bb3e50306889706acab945c3bc1bd5ec9408e3b2037645fdc6fe1aef2c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-301-50d73fb6/soll-pr-301-linux-x64"
      sha256 "c43ecebe98f48e400b255da841a7ea57fddc761cf5802ae960bc79b04cfdc1d7"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-301"
  end

  def caveats
    <<~EOS
      Experimental build from PR #301.
      Do not use in production. The binary is installed as
      `soll-pr-301` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-301", "--help"
  end
end
