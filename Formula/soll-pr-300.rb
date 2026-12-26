class SollPr300 < Formula
  desc "Soll preview build (PR #300)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.300.544516af"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-300-544516af/soll-pr-300-macos-arm64"
    sha256 "82378ac63d840e9a36874d0519b42838329e048b13af8a3d88a99ee984b6feb8"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-300-544516af/soll-pr-300-linux-arm64"
      sha256 "0198811d362d80c1c19eb53de74eda52cced6d19b27cff56637b4ea94610e14f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-300-544516af/soll-pr-300-linux-x64"
      sha256 "cfb3e4432c1d1de76ab161d4a03357ab9487703744c8a5cc43a0631ebb4a159a"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-300"
  end

  def caveats
    <<~EOS
      Experimental build from PR #300.
      Do not use in production. The binary is installed as
      `soll-pr-300` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-300", "--help"
  end
end
