class SollPr143 < Formula
  desc "Soll preview build (PR #143)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.143.27d98bbc"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-27d98bbc/soll-pr-143-macos-arm64"
    sha256 "0080151353f3262f0cc2490c1137eb42783fb420fc5f2964c8f896b58b7f9bf4"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-27d98bbc/soll-pr-143-linux-arm64"
      sha256 "62e058ab379238ad99efe4af64b8198bb5f54109eb20d2c180b136fdaae59569"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-27d98bbc/soll-pr-143-linux-x64"
      sha256 "48b5b57f6bfa832de6a9a778425bda01607512bbdec86e5c1e16b8bcff9f1770"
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
