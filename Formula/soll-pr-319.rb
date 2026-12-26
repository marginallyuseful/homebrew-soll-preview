class SollPr319 < Formula
  desc "Soll preview build (PR #319)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.319.3b87a1ec"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-319-3b87a1ec/soll-pr-319-macos-arm64"
    sha256 "bd10be64873d6fba2e0e17b53dcd0e182131983885bebed405dd96eb414348a9"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-319-3b87a1ec/soll-pr-319-linux-arm64"
      sha256 "db63d956a889fe267106cc84d43ad6a9be63889884b6f6f64c81618fca59df0a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-319-3b87a1ec/soll-pr-319-linux-x64"
      sha256 "251db7fd764f4503216e5eaa971056e8e806d0a992ea5da4e27764fc823d6b64"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-319"
  end

  def caveats
    <<~EOS
      Experimental build from PR #319.
      Do not use in production. The binary is installed as
      `soll-pr-319` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-319", "--help"
  end
end
