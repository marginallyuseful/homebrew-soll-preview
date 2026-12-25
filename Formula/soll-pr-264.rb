class SollPr264 < Formula
  desc "Soll preview build (PR #264)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.264.6cc687d8"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-264-6cc687d8/soll-pr-264-macos-arm64"
    sha256 "e71fa57be3d264a9d5e7b1234a80a76776475e92a6ec59c94342c953c1253b12"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-264-6cc687d8/soll-pr-264-linux-arm64"
      sha256 "9f99ea0316dd96e27b5c6018b17f67bec46c3f3cab383c78aa96e0e91ac5a66e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-264-6cc687d8/soll-pr-264-linux-x64"
      sha256 "f3121026383b7b6a1e1e4f22f59357a5ae969ccf59662609ab5403c3c446cd1a"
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
