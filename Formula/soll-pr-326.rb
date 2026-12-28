class SollPr326 < Formula
  desc "Soll preview build (PR #326)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.326.a19c774a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-326-a19c774a/soll-pr-326-macos-arm64"
    sha256 "8079c3a27202d8b3d1ef5f49c41d5df6e01b4012ed0fe5120f7af964442e3518"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-326-a19c774a/soll-pr-326-linux-arm64"
      sha256 "df9958b6970ce14aed7814c30a15f70a2b955c3d5c62c6bcf9e81005319af4e6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-326-a19c774a/soll-pr-326-linux-x64"
      sha256 "43a11b930b90866169f99aa27e833ed7a4113d757b581dda15d3c853b4d7c87b"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-326"
  end

  def caveats
    <<~EOS
      Experimental build from PR #326.
      Do not use in production. The binary is installed as
      `soll-pr-326` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-326", "--help"
  end
end
