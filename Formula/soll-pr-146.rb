class SollPr146 < Formula
  desc "Soll preview build (PR #146)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.146.68d50baa"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-146-68d50baa/soll-pr-146-macos-arm64"
    sha256 "703b896094d1991c5c8fa9c51107ae88d699acece85657a9f3289c86687cae4c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-146-68d50baa/soll-pr-146-linux-arm64"
      sha256 "2f200b9fa5442a72e3405323131ed7802ea65db470a530de07588d9cf54d2a30"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-146-68d50baa/soll-pr-146-linux-x64"
      sha256 "6e743655dcda621b98ebcb9aef2c37ac15fad3e664e2c989cfee6c4043de1a99"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-146"
  end

  def caveats
    <<~EOS
      Experimental build from PR #146.
      Do not use in production. The binary is installed as
      `soll-pr-146` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-146", "--help"
  end
end
