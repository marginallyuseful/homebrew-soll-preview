class SollPr143 < Formula
  desc "Soll preview build (PR #143)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.143.9ba249c0"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-9ba249c0/soll-pr-143-macos-arm64"
    sha256 "49cb9eb996a239e7d9c361bd02b92db3ba718983cc502bc759ca29846cc084f9"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-9ba249c0/soll-pr-143-linux-arm64"
      sha256 "f35ab2c48acb61bf4b029efb7936caeb2efcb47277fca8d2895d37e3972a39ee"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-9ba249c0/soll-pr-143-linux-x64"
      sha256 "edd1e10e5bcde7b74ce58b0d9f1a8e88459a90703c19e2099b78f1557a366ac0"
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
