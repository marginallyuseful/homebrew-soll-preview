class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.8d1f3781"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-8d1f3781/soll-pr-148-macos-arm64"
    sha256 "db86982bfbfee777930514b5d0d92961ea6d72e8e4a7af09ba2c1f4f625b36c1"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-8d1f3781/soll-pr-148-linux-arm64"
      sha256 "4f4f87164bf4fabe355b08ed63d2b8ae4e1440d9a3331617521e5eac43cd9311"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-8d1f3781/soll-pr-148-linux-x64"
      sha256 "08b716e0b8c7b2157a74fa4141925f77b10e60e2d525e6a01202dfd6f63fd2a7"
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
