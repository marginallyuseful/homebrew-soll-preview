class SollPr147 < Formula
  desc "Soll preview build (PR #147)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.147.edbc0f2e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-edbc0f2e/soll-pr-147-macos-arm64"
    sha256 "878985d12063bdfc1a924765c4299b6c6db99d84328a648036452d21be22dca4"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-edbc0f2e/soll-pr-147-linux-arm64"
      sha256 "eaf8ed089817fdbc7bf6abab489cba13520662b77b4589ae576b3951a167aa77"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-edbc0f2e/soll-pr-147-linux-x64"
      sha256 "f3c764413a57bb667f3159250a093b1ebf66da5763993493a358019091cd7123"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-147"
  end

  def caveats
    <<~EOS
      Experimental build from PR #147.
      Do not use in production. The binary is installed as
      `soll-pr-147` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-147", "--help"
  end
end
