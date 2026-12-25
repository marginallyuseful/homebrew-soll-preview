class SollPr264 < Formula
  desc "Soll preview build (PR #264)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.264.7aeeb931"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-264-7aeeb931/soll-pr-264-macos-arm64"
    sha256 "862ef4f4a72c9ff5b918f5d6ff2e156905db72f366c09f63645fef8960ff6de1"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-264-7aeeb931/soll-pr-264-linux-arm64"
      sha256 "6e410b0176e19b083c25fe4088f83b89e6d1c6fd3b6581d28af15f16d5cc5812"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-264-7aeeb931/soll-pr-264-linux-x64"
      sha256 "0131bdd227fccbbe732f497914501af588b30d41ac78f1aceab7d71225f30774"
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
