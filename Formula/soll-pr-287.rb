class SollPr287 < Formula
  desc "Soll preview build (PR #287)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.287.de69961a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-287-de69961a/soll-pr-287-macos-arm64"
    sha256 "6bbb427017333532ab901ab856e49a4a812dadba22ad1a29e473ead6e22a58c6"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-287-de69961a/soll-pr-287-linux-arm64"
      sha256 "f623567c82704dbf70097f23c47d02a8a5725836c6bbd27eb089244ff7ef6d01"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-287-de69961a/soll-pr-287-linux-x64"
      sha256 "e9006393d1110c1ee7a713fcbf5ff27e8380808a5d2cccfbd0dfa1aae76de670"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-287"
  end

  def caveats
    <<~EOS
      Experimental build from PR #287.
      Do not use in production. The binary is installed as
      `soll-pr-287` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-287", "--help"
  end
end
