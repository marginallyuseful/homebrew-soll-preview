class SollPr290 < Formula
  desc "Soll preview build (PR #290)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.290.6c6683c8"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-290-6c6683c8/soll-pr-290-macos-arm64"
    sha256 "be207a7205b6fb2655026938dcc417c5b147ec3261376f5a6107d9f51d0f978b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-290-6c6683c8/soll-pr-290-linux-arm64"
      sha256 "61ea0ccbef18a2fa588da9861141204690eeb540fedee73af61d513a48f4a672"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-290-6c6683c8/soll-pr-290-linux-x64"
      sha256 "246147ea1f6a11699f4dd318f9faf8524b67855e995189602c51e552dcb3027b"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-290"
  end

  def caveats
    <<~EOS
      Experimental build from PR #290.
      Do not use in production. The binary is installed as
      `soll-pr-290` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-290", "--help"
  end
end
