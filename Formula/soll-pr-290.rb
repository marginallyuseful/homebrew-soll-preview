class SollPr290 < Formula
  desc "Soll preview build (PR #290)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.290.36db941d"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-290-36db941d/soll-pr-290-macos-arm64"
    sha256 "00995cdc30fb6ad9319b181f8b7ebfbef6a0abf8538d93ccc2250ac389462746"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-290-36db941d/soll-pr-290-linux-arm64"
      sha256 "b921b60351633d292cb3f8006a9e5e92b2f8fcae463fc20076dc9e5d9f87bcae"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-290-36db941d/soll-pr-290-linux-x64"
      sha256 "13d55389e808aabeb0ceb27134cec902feb76915c6033e6f7a63e91870a6c195"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-290"
  end

  def caveats
    <<~EOS
      Experimental build from PR #290.
      Do not use in production. The binary is installed as
      `soll-pr-290` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-290", "--help"
  end
end
