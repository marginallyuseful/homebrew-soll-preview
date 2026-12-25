class SollPr264 < Formula
  desc "Soll preview build (PR #264)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.264.5e009ba0"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-264-5e009ba0/soll-pr-264-macos-arm64"
    sha256 "64f01a0108f150200eebc5387b82b262a255a3ba9cf6aac28a9dc5b1654c4e00"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-264-5e009ba0/soll-pr-264-linux-arm64"
      sha256 "ae6897eedc6741e82a0ad80a1f69fd6757639b0739b4a9b7d04abf3ab48e2d71"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-264-5e009ba0/soll-pr-264-linux-x64"
      sha256 "7d0b259d4a59dc5ff00709dc1180f3719a83a385c1893b48a4cfe6f4b8eff247"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-264"
  end

  def caveats
    <<~EOS
      Experimental build from PR #264.
      Do not use in production. The binary is installed as
      `soll-pr-264` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-264", "--help"
  end
end
