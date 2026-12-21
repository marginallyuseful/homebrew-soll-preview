class SollPr234 < Formula
  desc "Soll preview build (PR #234)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.234.bb72418c"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-234-bb72418c/soll-pr-234-macos-arm64"
    sha256 "0c2964ed90f1ce15258328150f85d719c2b9b453eef3516bd669a0b1832a0e2c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-234-bb72418c/soll-pr-234-linux-arm64"
      sha256 "8a6d2650a20744dde75360733b3472a6100d16aa31e983837d5acee9deac85be"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-234-bb72418c/soll-pr-234-linux-x64"
      sha256 "1b77f2abdf0185a6ff4e23148f8670ee60769e40f0347f77499eb8824122574e"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-234"
  end

  def caveats
    <<~EOS
      Experimental build from PR #234.
      Do not use in production. The binary is installed as
      `soll-pr-234` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-234", "--help"
  end
end
