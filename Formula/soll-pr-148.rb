class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.4dcb7053"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-4dcb7053/soll-pr-148-macos-arm64"
    sha256 "9b899882f4b5afed9ac8d6d2006f7306c1555c7fbdb89b38b31827c5653b99bd"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-4dcb7053/soll-pr-148-linux-arm64"
      sha256 "1d3520b9ab65041e6fd024062a140b7310e82185452396bcf0bc2a9ee6c3bced"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-4dcb7053/soll-pr-148-linux-x64"
      sha256 "2f2f2dada7fd852aec0764b0573f218fdd4f344438538b386e127da9ae2e26ba"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-148"
  end

  def caveats
    <<~EOS
      Experimental build from PR #148.
      Do not use in production. The binary is installed as
      `soll-pr-148` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-148", "--help"
  end
end
