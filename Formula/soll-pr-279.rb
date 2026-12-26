class SollPr279 < Formula
  desc "Soll preview build (PR #279)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.279.830f33ca"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-279-830f33ca/soll-pr-279-macos-arm64"
    sha256 "8d69248d4593f2b7b13b3da4d082b33445d12e273e5c804d1272d94639a72cce"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-279-830f33ca/soll-pr-279-linux-arm64"
      sha256 "748a965feccf8552c29e5251e7854c7cec90830ab3c1929554b4d2ab0842d7cf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-279-830f33ca/soll-pr-279-linux-x64"
      sha256 "fc31d12892120f7ee0ab1d5124ee7adc18b4d0a76ab5162c765e8360dbfa8e15"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-279"
  end

  def caveats
    <<~EOS
      Experimental build from PR #279.
      Do not use in production. The binary is installed as
      `soll-pr-279` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-279", "--help"
  end
end
