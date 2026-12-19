class SollPr143 < Formula
  desc "Soll preview build (PR #143)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.143.bba5a79e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-bba5a79e/soll-pr-143-macos-arm64"
    sha256 "28c4826245b7baa8d93b9cd66f9f73b90473a4b1437248675491530736000c80"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-bba5a79e/soll-pr-143-linux-arm64"
      sha256 "d12e7218e68626a91514045b5744f203f49e6fb7619865a44505b0cfbb1360fd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-bba5a79e/soll-pr-143-linux-x64"
      sha256 "decb06150c6b1475350d01d8e701b19c48618caa40a505b09328c123f1aec72d"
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
