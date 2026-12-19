class SollPr153 < Formula
  desc "Soll preview build (PR #153)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.153.54c4e392"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-153-54c4e392/soll-pr-153-macos-arm64"
    sha256 "91b277f10e4fe55b2e867963045cd6cf8696061082bd2a838fadb082d559a6db"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-153-54c4e392/soll-pr-153-linux-arm64"
      sha256 "aa20d1f2120e7eaf1e89f655bb5c2a6ff9d7482251ab88b583a02e99d961b1d7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-153-54c4e392/soll-pr-153-linux-x64"
      sha256 "5883e8d029f7db4ec58749d7e9911010dfcf20a57d7f8b24acf27a12646880ea"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-153"
  end

  def caveats
    <<~EOS
      Experimental build from PR #153.
      Do not use in production. The binary is installed as
      `soll-pr-153` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-153", "--help"
  end
end
