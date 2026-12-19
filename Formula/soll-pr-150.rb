class SollPr150 < Formula
  desc "Soll preview build (PR #150)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.150.92053489"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-150-92053489/soll-pr-150-macos-arm64"
    sha256 "eb88ae15ea8b53a4157d7a70dde654e8467ac7a38228e0522392688e2dffc021"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-150-92053489/soll-pr-150-linux-arm64"
      sha256 "9430d25f8764e1092b3f60ade5bd221b0bc20f98627a51afc89da0e6213e3035"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-150-92053489/soll-pr-150-linux-x64"
      sha256 "a96156d366004edda721836ee442a447f7571503e1a2391dc97a33de6e963e78"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-150"
  end

  def caveats
    <<~EOS
      Experimental build from PR #150.
      Do not use in production. The binary is installed as
      `soll-pr-150` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-150", "--help"
  end
end
