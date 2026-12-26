class SollPr263 < Formula
  desc "Soll preview build (PR #263)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.263.fa9e4a65"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-fa9e4a65/soll-pr-263-macos-arm64"
    sha256 "5d0632fe615edbb0005a6ab44a34a45a5510fc418c3bf256e593e0cf1d6f018d"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-fa9e4a65/soll-pr-263-linux-arm64"
      sha256 "b63b5c2a8ae69618bccacf6752464363714bcf4b5a038bd5dc1cbf9d2cbd4729"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-fa9e4a65/soll-pr-263-linux-x64"
      sha256 "49e9ab2f11afc422d361c7d8a8fce882757a64815b7281116e2af2efba3c0cc2"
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
