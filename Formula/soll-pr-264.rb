class SollPr264 < Formula
  desc "Soll preview build (PR #264)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.264.5f1a7e1e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-264-5f1a7e1e/soll-pr-264-macos-arm64"
    sha256 "1594efabcea0154ffc3f13e27bee896d1d0b5c3b9d199a6793449281ab3c0989"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-264-5f1a7e1e/soll-pr-264-linux-arm64"
      sha256 "f70906e2fcf3d8dab582a3f22f5512071bc5204fee206a57ccb4f94d51c56cdb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-264-5f1a7e1e/soll-pr-264-linux-x64"
      sha256 "0471dc18bb5f37be0f995d924fd2cfb60fc0ebd6e6137385aa89ed925121ed45"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-264"
  end

  def caveats
    <<~EOS
      Experimental build from PR #264.
      Do not use in production. The binary is installed as
      `soll-pr-264` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-264", "--help"
  end
end
