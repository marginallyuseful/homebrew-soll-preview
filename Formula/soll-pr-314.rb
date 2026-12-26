class SollPr314 < Formula
  desc "Soll preview build (PR #314)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.314.83f01c84"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-314-83f01c84/soll-pr-314-macos-arm64"
    sha256 "e33fe04d8124f6c54c495493f0a1530cc492ed86c66cb2a955641db62e50115f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-314-83f01c84/soll-pr-314-linux-arm64"
      sha256 "97b96124df1d9f5aa6d15e10c66b91a46a60f9f1d577a5e1ea3104be9c6a47e2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-314-83f01c84/soll-pr-314-linux-x64"
      sha256 "05b3d9b68ee935b326b67c9746e777a774c7263a38fc6c804cf29a47eacba8dd"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-314"
  end

  def caveats
    <<~EOS
      Experimental build from PR #314.
      Do not use in production. The binary is installed as
      `soll-pr-314` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-314", "--help"
  end
end
