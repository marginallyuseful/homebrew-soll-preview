class SollPr302 < Formula
  desc "Soll preview build (PR #302)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.302.0054d8b6"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-302-0054d8b6/soll-pr-302-macos-arm64"
    sha256 "8b6c330ead76d17be427d991ce60761489a368519f7864484417d71f5c31309b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-302-0054d8b6/soll-pr-302-linux-arm64"
      sha256 "fb923008fd6b49bcb569d8ccca0c68d77aa4308f3ea9ebe9e623eca69a666a06"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-302-0054d8b6/soll-pr-302-linux-x64"
      sha256 "bb5574b792f522d240f43322733f3d16078bc2075529f3d108636c1ba3379220"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-302"
  end

  def caveats
    <<~EOS
      Experimental build from PR #302.
      Do not use in production. The binary is installed as
      `soll-pr-302` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-302", "--help"
  end
end
