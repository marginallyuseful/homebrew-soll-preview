class SollPr143 < Formula
  desc "Soll preview build (PR #143)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.143.26299f06"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-26299f06/soll-pr-143-macos-arm64"
    sha256 "7b3629ad60e8b84fce4e5fac8880ccff4fbe915411d179d48d2ce3a7831b5a10"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-26299f06/soll-pr-143-linux-arm64"
      sha256 "02b1f61248c655699720b41cbe659d43b92be72d1b84d183c8386a6f72fde980"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-26299f06/soll-pr-143-linux-x64"
      sha256 "f508fe025c36ae5139fd5ef57d66c7c5a80568242b2298d131c3896a98e19f81"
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
