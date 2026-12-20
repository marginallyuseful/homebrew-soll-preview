class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.6bbd4c54"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-6bbd4c54/soll-pr-148-macos-arm64"
    sha256 "601c147d94fe10eae8cd74b57d38f13fde1ae176982ba5526bf7b1b62916b431"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-6bbd4c54/soll-pr-148-linux-arm64"
      sha256 "0fa33f5c252b0980a4e504c2c948954bd166067c9c0ddb654c6a7e286b5aa290"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-6bbd4c54/soll-pr-148-linux-x64"
      sha256 "990059586107dc2d9e19e8237e9bddde5d318f51da22a97b0b3f72defd6292ed"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-148"
  end

  def caveats
    <<~EOS
      Experimental build from PR #148.
      Do not use in production. The binary is installed as
      `soll-pr-148` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-148", "--help"
  end
end
