class SollPr215 < Formula
  desc "Soll preview build (PR #215)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.215.064701e4"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-215-064701e4/soll-pr-215-macos-arm64"
    sha256 "87914160b1b8726e8751dc3665178b169e5c2f05b651c7b6e3a24d2dbf9f0a76"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-215-064701e4/soll-pr-215-linux-arm64"
      sha256 "9787f082ca2dd14a83b614a628bf4423fc84d45959b9cb512172704641898629"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-215-064701e4/soll-pr-215-linux-x64"
      sha256 "1189a6e06378eaa2631a9afa6dc813a98c6a108ae84733be8513d65e3d4d711c"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-215"
  end

  def caveats
    <<~EOS
      Experimental build from PR #215.
      Do not use in production. The binary is installed as
      `soll-pr-215` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-215", "--help"
  end
end
