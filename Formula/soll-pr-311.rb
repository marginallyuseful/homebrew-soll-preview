class SollPr311 < Formula
  desc "Soll preview build (PR #311)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.311.d3716198"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-311-d3716198/soll-pr-311-macos-arm64"
    sha256 "bc87e828a802ce47327e986ab38a9576408d194aaa7642df7e2f5eddd9fbd4ed"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-311-d3716198/soll-pr-311-linux-arm64"
      sha256 "5c9588a2438c0a3faf80f38474f6378767c43f16eef3313aff162163b4957adf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-311-d3716198/soll-pr-311-linux-x64"
      sha256 "2fb0cd1156591964738378ac3855246d06f678a6bfb04843e7dcb979e5cfbbba"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-311"
  end

  def caveats
    <<~EOS
      Experimental build from PR #311.
      Do not use in production. The binary is installed as
      `soll-pr-311` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-311", "--help"
  end
end
