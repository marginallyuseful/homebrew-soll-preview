class SollPr143 < Formula
  desc "Soll preview build (PR #143)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.143.b9f19b99"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-b9f19b99/soll-pr-143-macos-arm64"
    sha256 "64a24bfc66d1857df52a14007029b875cfb0a452f3e6c1638a56464f2485e63c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-b9f19b99/soll-pr-143-linux-arm64"
      sha256 "49397b47e1c1495a3c832d35895591f5041cfd2bf9129c12a1e60a0be9060636"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-b9f19b99/soll-pr-143-linux-x64"
      sha256 "30edaffd5b2c7eb1abb5f91dc1704805fdc98eb59414bbac25a6f476b235a791"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-143"
  end

  def caveats
    <<~EOS
      Experimental build from PR #143.
      Do not use in production. The binary is installed as
      `soll-pr-143` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-143", "--help"
  end
end
