class SollPr174 < Formula
  desc "Soll preview build (PR #174)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.174.c14b9a24"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-174-c14b9a24/soll-pr-174-macos-arm64"
    sha256 "a2d4e7dc3e07f467c087c257c9828887f42d687705377909955e9d284bea22d7"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-174-c14b9a24/soll-pr-174-linux-arm64"
      sha256 "9c0b067b2b2df53e5a1d670aac9c2855e33cf5ec30ae20d832464c3250d21285"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-174-c14b9a24/soll-pr-174-linux-x64"
      sha256 "508622b6ae91d643ca907f64b58611527a37bde1cce73b28bd812505f7935baa"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-174"
  end

  def caveats
    <<~EOS
      Experimental build from PR #174.
      Do not use in production. The binary is installed as
      `soll-pr-174` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-174", "--help"
  end
end
