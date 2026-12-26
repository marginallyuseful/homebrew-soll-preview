class SollPr306 < Formula
  desc "Soll preview build (PR #306)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.306.1956c55f"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-306-1956c55f/soll-pr-306-macos-arm64"
    sha256 "e3be081f27488d88c3e1c9a237f2a77b1834e89185e6437a1d1bac5b7b0aaa46"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-306-1956c55f/soll-pr-306-linux-arm64"
      sha256 "ea0932abbe301f529036b6d054178e7d0b8aa0182fb06b2d7358ab0c5d42cf76"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-306-1956c55f/soll-pr-306-linux-x64"
      sha256 "2859a0f71ebd9a1db9e30a13ce80fec196cd05bfd8c6ac5701939e97c317f3a2"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-306"
  end

  def caveats
    <<~EOS
      Experimental build from PR #306.
      Do not use in production. The binary is installed as
      `soll-pr-306` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-306", "--help"
  end
end
