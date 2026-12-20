class SollPr199 < Formula
  desc "Soll preview build (PR #199)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.199.bdcb308e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-199-bdcb308e/soll-pr-199-macos-arm64"
    sha256 "09696168f1ffd20fd94d9999b650c04587577e590eb6e183d7681d5a3c62d154"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-199-bdcb308e/soll-pr-199-linux-arm64"
      sha256 "dfe78b1c3474be8a75bfb9a40a96c7ea31929a40d833ee6161f25ce60fc4ddd2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-199-bdcb308e/soll-pr-199-linux-x64"
      sha256 "48ee98c1caf0606538094d08e23c29bf2934db6bba85de2f20a8102e0b6afd38"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-199"
  end

  def caveats
    <<~EOS
      Experimental build from PR #199.
      Do not use in production. The binary is installed as
      `soll-pr-199` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-199", "--help"
  end
end
