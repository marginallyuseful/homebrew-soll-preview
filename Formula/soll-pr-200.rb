class SollPr200 < Formula
  desc "Soll preview build (PR #200)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.200.e2cd02f1"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-200-e2cd02f1/soll-pr-200-macos-arm64"
    sha256 "a46b3bc52de499f3850b3faf3af6ce9c2f2c0dba531fdebdd4fb5da3ebf1423c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-200-e2cd02f1/soll-pr-200-linux-arm64"
      sha256 "a791e0314128f7d01d709c89874ec808b176af0a17a9b7405a60ef336f295322"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-200-e2cd02f1/soll-pr-200-linux-x64"
      sha256 "7e2c67cd0a8dcf933c917e5e3ae8d20136d41d4d5f6e195ddefed8d0aee0300e"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-200"
  end

  def caveats
    <<~EOS
      Experimental build from PR #200.
      Do not use in production. The binary is installed as
      `soll-pr-200` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-200", "--help"
  end
end
