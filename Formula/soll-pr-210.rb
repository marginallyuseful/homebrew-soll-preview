class SollPr210 < Formula
  desc "Soll preview build (PR #210)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.210.34e50de4"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-210-34e50de4/soll-pr-210-macos-arm64"
    sha256 "e81e54998924412c94f5a5315499de0920f6125bc6783cd7c6ed469d89515acb"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-210-34e50de4/soll-pr-210-linux-arm64"
      sha256 "f9522283c7f2c979c8d9fda0029a17339c96040ad457880ccae8aa955604fd3c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-210-34e50de4/soll-pr-210-linux-x64"
      sha256 "55302ead79e9181df3132291250cbceac14d4c9ee078b5257c496abca006920d"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-210"
  end

  def caveats
    <<~EOS
      Experimental build from PR #210.
      Do not use in production. The binary is installed as
      `soll-pr-210` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-210", "--help"
  end
end
