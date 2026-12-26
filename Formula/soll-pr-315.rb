class SollPr315 < Formula
  desc "Soll preview build (PR #315)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.315.1a7309e4"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-315-1a7309e4/soll-pr-315-macos-arm64"
    sha256 "e5c64a33a5b3f9100787eaba4454a42f1e6de750318e8f13a7d1f24cf398781b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-315-1a7309e4/soll-pr-315-linux-arm64"
      sha256 "0f513076f0fcf16e16722f6be8a9ee110fd1c547e69d3f78a6c02c16d250b8e8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-315-1a7309e4/soll-pr-315-linux-x64"
      sha256 "99453abe4e2988d36c721e37da708307edb2ae34d4a3a5806f564c28d4bdc8d6"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-315"
  end

  def caveats
    <<~EOS
      Experimental build from PR #315.
      Do not use in production. The binary is installed as
      `soll-pr-315` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-315", "--help"
  end
end
