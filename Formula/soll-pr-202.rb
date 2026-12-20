class SollPr202 < Formula
  desc "Soll preview build (PR #202)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.202.6a257b0d"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-202-6a257b0d/soll-pr-202-macos-arm64"
    sha256 "0b5515255ffcd8a2aa97dcdbd4c52dfd0b7a91cf67bb30db052686e688d57a51"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-202-6a257b0d/soll-pr-202-linux-arm64"
      sha256 "84157dafe96731ae945bb2d3034d3319ef675628cfb50bf7ded64182c8081fa1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-202-6a257b0d/soll-pr-202-linux-x64"
      sha256 "d2a43ca07b72219674de59386184a04edcaa121c0cb6f9262322065cfc1e5b71"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-202"
  end

  def caveats
    <<~EOS
      Experimental build from PR #202.
      Do not use in production. The binary is installed as
      `soll-pr-202` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-202", "--help"
  end
end
