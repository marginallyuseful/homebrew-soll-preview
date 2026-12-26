class SollPr263 < Formula
  desc "Soll preview build (PR #263)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.263.4d56c438"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-4d56c438/soll-pr-263-macos-arm64"
    sha256 "c84f849d4802065f8ac83737acf2d796ef01a49cf3792d31527fb1c180810cde"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-4d56c438/soll-pr-263-linux-arm64"
      sha256 "2851e412193d91c714c0d1364a3262db4f3e14b52a0d67e65869da57dccfcba1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-4d56c438/soll-pr-263-linux-x64"
      sha256 "e21ea5489a7d1315a0e68fcd61f923557a18538fe04520068fbcd72981252c9a"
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
