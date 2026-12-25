class SollPr272 < Formula
  desc "Soll preview build (PR #272)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.272.1b1a4205"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-272-1b1a4205/soll-pr-272-macos-arm64"
    sha256 "54f0141ac5bdb41a44864c4503adab74f00f11981c410f0e290a002fa7b3f546"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-272-1b1a4205/soll-pr-272-linux-arm64"
      sha256 "201b15a3dd53194a1b37f62e99cc87274b41215b326dbc25b0d370a4e57f6c92"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-272-1b1a4205/soll-pr-272-linux-x64"
      sha256 "598bff6eb21ba4cfe9f25442d40bf34748d2f122ed1edc527461a4127f04b79f"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-272"
  end

  def caveats
    <<~EOS
      Experimental build from PR #272.
      Do not use in production. The binary is installed as
      `soll-pr-272` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-272", "--help"
  end
end
