class SollPr215 < Formula
  desc "Soll preview build (PR #215)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.215.a89f7a51"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-215-a89f7a51/soll-pr-215-macos-arm64"
    sha256 "8104e4f6a9d0b120494f695a63b33e68ac42ba30cf0a98a9b1e3b4196d7e7018"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-215-a89f7a51/soll-pr-215-linux-arm64"
      sha256 "16ab88f4d8c4d40744040bce27ab4c6af48f5aba2ea7ff4853276d7dec9efeb8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-215-a89f7a51/soll-pr-215-linux-x64"
      sha256 "5ce05eef7000b2d1d87fb1b0cc353f3d9d8f4e7462e1c632f370ca2b5ca57d43"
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
