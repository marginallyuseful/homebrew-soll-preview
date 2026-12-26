class SollPr300 < Formula
  desc "Soll preview build (PR #300)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.300.1b19a3c7"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-300-1b19a3c7/soll-pr-300-macos-arm64"
    sha256 "a95f77a1cfd05a766a931609d4b2d657215a5335ba4c07e246b0e05a7721455c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-300-1b19a3c7/soll-pr-300-linux-arm64"
      sha256 "29d80551cae57a9a87bcbbd4e7edc9f1df4386afe6cee8a035fb3b6835e3f460"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-300-1b19a3c7/soll-pr-300-linux-x64"
      sha256 "c81472609f345e1affa05fa8fa2371e6afc755627b739cff95638ec0b4534136"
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
