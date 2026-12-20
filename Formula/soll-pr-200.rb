class SollPr200 < Formula
  desc "Soll preview build (PR #200)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.200.b9abd2e5"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-200-b9abd2e5/soll-pr-200-macos-arm64"
    sha256 "e18048b685ec8206608819a3531dd5f13afc1543ea6bc3a0a4c8e9edaf7ae561"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-200-b9abd2e5/soll-pr-200-linux-arm64"
      sha256 "92fe653f08edb6d2c5845f573500139e3c3ec827f49a3985fae8add8c70418cf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-200-b9abd2e5/soll-pr-200-linux-x64"
      sha256 "217aa25c826811585632cd1de3f1891d1955f8e04612ed543ffdf53070bbcf34"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-200"
  end

  def caveats
    <<~EOS
      Experimental build from PR #200.
      Do not use in production. The binary is installed as
      `soll-pr-200` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-200", "--help"
  end
end
