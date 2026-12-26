class SollPr281 < Formula
  desc "Soll preview build (PR #281)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.281.333b15c7"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-281-333b15c7/soll-pr-281-macos-arm64"
    sha256 "2cd64fa7214bd967d62bcbe86dc05fccca18a430ec87e10156d8fcdea62ee3eb"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-281-333b15c7/soll-pr-281-linux-arm64"
      sha256 "283173bd3f325fe7fc6cf961373ff625271429c14b24e7ac3c934c8beada5ac5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-281-333b15c7/soll-pr-281-linux-x64"
      sha256 "668c1527eb3c3fc61bcacf713ad85619adc3d56ad5fba81c2f4b7d37ccf1b773"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-281"
  end

  def caveats
    <<~EOS
      Experimental build from PR #281.
      Do not use in production. The binary is installed as
      `soll-pr-281` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-281", "--help"
  end
end
