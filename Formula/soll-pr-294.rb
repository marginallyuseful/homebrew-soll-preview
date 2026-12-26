class SollPr294 < Formula
  desc "Soll preview build (PR #294)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.294.0999dbbc"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-294-0999dbbc/soll-pr-294-macos-arm64"
    sha256 "4965b33e80841001c8e97d40e0285558341c0ec0460dd8a4fc972890270f2194"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-294-0999dbbc/soll-pr-294-linux-arm64"
      sha256 "dbcd5ec543dcb089e1bcaf9fa9dbb622b3dd3b6cee37bc4b6a0ae79be10fc2e3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-294-0999dbbc/soll-pr-294-linux-x64"
      sha256 "a8289f21aee1f9a4d1abe530576def7ade16da738e16ab8d11c19de9d9236747"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-294"
  end

  def caveats
    <<~EOS
      Experimental build from PR #294.
      Do not use in production. The binary is installed as
      `soll-pr-294` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-294", "--help"
  end
end
