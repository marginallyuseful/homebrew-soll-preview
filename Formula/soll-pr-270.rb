class SollPr270 < Formula
  desc "Soll preview build (PR #270)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.270.53b2fd3b"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-270-53b2fd3b/soll-pr-270-macos-arm64"
    sha256 "2ecb0f5781b7d5b8c43bfcc6cb038d503ab3e2f2ec0acfd69ef1b3d02862e2f1"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-270-53b2fd3b/soll-pr-270-linux-arm64"
      sha256 "b4e9cc977a5482a0af75103d8a1de527b8e2e2c41fdf94e6fe9a2f37cd53a50c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-270-53b2fd3b/soll-pr-270-linux-x64"
      sha256 "23be304ab3cc991a9ef690094ac982b4a1637cb2db276c361e0e2ceee2ba2e20"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-270"
  end

  def caveats
    <<~EOS
      Experimental build from PR #270.
      Do not use in production. The binary is installed as
      `soll-pr-270` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-270", "--help"
  end
end
