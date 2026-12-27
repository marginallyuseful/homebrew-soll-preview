class SollPr263 < Formula
  desc "Soll preview build (PR #263)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.263.dfa89581"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-dfa89581/soll-pr-263-macos-arm64"
    sha256 "f6df66776d9ecabba68add87726bdad6461d060ca7761ed8ae625bc7307bc9d2"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-dfa89581/soll-pr-263-linux-arm64"
      sha256 "26e014a3d27fe61794ad7face4f7993d88e9c5422f14005dd64772bfd9bd3208"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-dfa89581/soll-pr-263-linux-x64"
      sha256 "c68a279048cf444a2d4faa946e1154da3f024168878d54f08b1ded195f0a0415"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-263"
  end

  def caveats
    <<~EOS
      Experimental build from PR #263.
      Do not use in production. The binary is installed as
      `soll-pr-263` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-263", "--help"
  end
end
