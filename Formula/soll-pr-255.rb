class SollPr255 < Formula
  desc "Soll preview build (PR #255)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.255.0ff52ade"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-0ff52ade/soll-pr-255-macos-arm64"
    sha256 "4abd4ed2ab17fca83a12652b7533a63f3bbe69a55eeed4d0d6cf40f804212c40"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-0ff52ade/soll-pr-255-linux-arm64"
      sha256 "7d08a18d13eb84568a9b032a7ee753e20dc354888507f1837aa21c2e0a1baf99"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-0ff52ade/soll-pr-255-linux-x64"
      sha256 "b0b20db1ba9dc423d4a32f6ab0f2fa54154a1d2d60161ac6d95ddb7b14ad11a1"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-255"
  end

  def caveats
    <<~EOS
      Experimental build from PR #255.
      Do not use in production. The binary is installed as
      `soll-pr-255` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-255", "--help"
  end
end
