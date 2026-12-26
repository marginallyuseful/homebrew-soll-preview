class SollPr285 < Formula
  desc "Soll preview build (PR #285)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.285.8ce60758"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-285-8ce60758/soll-pr-285-macos-arm64"
    sha256 "52de3c294001573aa3d314f472fe349d8cc1d3c616b71038bee15b9607e96fc9"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-285-8ce60758/soll-pr-285-linux-arm64"
      sha256 "371f7fe646fec2b75c9a9d7c4d0b86ad2374c954924c3744c2b00d5e2fb5e561"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-285-8ce60758/soll-pr-285-linux-x64"
      sha256 "16fedf1f189d2e50604e8e318a4a850e28c13f01053c8b12ff329bea6afd0b32"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-285"
  end

  def caveats
    <<~EOS
      Experimental build from PR #285.
      Do not use in production. The binary is installed as
      `soll-pr-285` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-285", "--help"
  end
end
