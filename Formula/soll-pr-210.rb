class SollPr210 < Formula
  desc "Soll preview build (PR #210)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.210.31e515bb"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-210-31e515bb/soll-pr-210-macos-arm64"
    sha256 "f6d10942c28affb6e7ac899dbbff07432612949953c105475183742f3fd09e6a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-210-31e515bb/soll-pr-210-linux-arm64"
      sha256 "1b63f9bcf49683a9453598a69aa61c743fe3b05d3209233f1442898099b2def9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-210-31e515bb/soll-pr-210-linux-x64"
      sha256 "e3baf5b8f746efd3a9e0313469818f0c0cf4d2f43c6f35322528e539cd4064fa"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-210"
  end

  def caveats
    <<~EOS
      Experimental build from PR #210.
      Do not use in production. The binary is installed as
      `soll-pr-210` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-210", "--help"
  end
end
