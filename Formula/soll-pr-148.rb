class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.6e899253"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-6e899253/soll-pr-148-macos-arm64"
    sha256 "9bf19aded1e26f988a6fc7687ba1bb80a73db16d2d5dae5d3e03974d88a6c243"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-6e899253/soll-pr-148-linux-arm64"
      sha256 "d177f5bbf425cb7aa9dd77d1dbc2be14e00cc180c15c1131bcc4e9fe0ffaba9a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-6e899253/soll-pr-148-linux-x64"
      sha256 "457d472dd8a2ce2e3c210065348aa4d1ad8d1b42f2a7d7c7e877ecd5a42af0aa"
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
