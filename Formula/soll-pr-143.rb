class SollPr143 < Formula
  desc "Soll preview build (PR #143)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.143.c757f32e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-c757f32e/soll-pr-143-macos-arm64"
    sha256 "7711116f2e70c56fc19c5112f03fdfa0a06bb742b076406ecc5a9887c91f3906"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-c757f32e/soll-pr-143-linux-arm64"
      sha256 "063c3d4b4292543602f8cd610404cd886477c33ec3db2499f20cc8d1a1101701"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-c757f32e/soll-pr-143-linux-x64"
      sha256 "9fcb20fa5f3d2f8b09e64051f56206c73904609db59dbe6ccfb3f2fd4a747aa3"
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
