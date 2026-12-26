class SollPr316 < Formula
  desc "Soll preview build (PR #316)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.316.8ceef851"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-8ceef851/soll-pr-316-macos-arm64"
    sha256 "8bd0b1ec4e147760fcb4e1a2fa424ea07409024944539dcafb7ad7de6ea0af7d"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-8ceef851/soll-pr-316-linux-arm64"
      sha256 "9963906daf0ae928aadfb5d42770617f3df30b8a71e834917ad7a0a7b5a2aebc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-8ceef851/soll-pr-316-linux-x64"
      sha256 "0fee2268542873884c04d5c970135e3496bd71d3bba24f8ad7cb1339f8cb5e93"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-316"
  end

  def caveats
    <<~EOS
      Experimental build from PR #316.
      Do not use in production. The binary is installed as
      `soll-pr-316` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-316", "--help"
  end
end
