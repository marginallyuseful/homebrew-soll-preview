class SollPr200 < Formula
  desc "Soll preview build (PR #200)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.200.7b38a27c"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-200-7b38a27c/soll-pr-200-macos-arm64"
    sha256 "2c037ef2061c5f828e4a146ba3089b0239ad2392793358820dd78e931fb26bd0"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-200-7b38a27c/soll-pr-200-linux-arm64"
      sha256 "7b681eab0ef2ac7e80819ce199c5d63f4e131abbc37f6b48a7a8bf692b8b152a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-200-7b38a27c/soll-pr-200-linux-x64"
      sha256 "02e9d9c44ffaaa1bbe56b0286a4d92b3539e17db28efa7c548ebdb12c5ce3ed9"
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
