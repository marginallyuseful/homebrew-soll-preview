class SollPr263 < Formula
  desc "Soll preview build (PR #263)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.263.a52264b3"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-a52264b3/soll-pr-263-macos-arm64"
    sha256 "8bb52c4af0a48760766534174b5f01dbf02d6935fa86246fba2c550b28ed85b3"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-a52264b3/soll-pr-263-linux-arm64"
      sha256 "3c330d388832cd287a1ce657661e47df5cc8beff40405baf4cbaff6381f39b3b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-a52264b3/soll-pr-263-linux-x64"
      sha256 "459dbe7941167d2a76c8c033699736d0660ad7c47069bf59089779161d036385"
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
