class SollPr230 < Formula
  desc "Soll preview build (PR #230)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.230.44f91367"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-230-44f91367/soll-pr-230-macos-arm64"
    sha256 "2f261cf70162a48865b9980aa027619e157e18776b65c1309fc3d44ca89e264f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-230-44f91367/soll-pr-230-linux-arm64"
      sha256 "808696b61073261cfe0e991482f8000ee842e2d9bbd42f2231c815392d62377f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-230-44f91367/soll-pr-230-linux-x64"
      sha256 "6a551ad70c9c6fb4ecab11b2f4eba432ce9513b2ca0a14034d7222be8a78790a"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-230"
  end

  def caveats
    <<~EOS
      Experimental build from PR #230.
      Do not use in production. The binary is installed as
      `soll-pr-230` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-230", "--help"
  end
end
