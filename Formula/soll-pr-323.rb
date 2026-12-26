class SollPr323 < Formula
  desc "Soll preview build (PR #323)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.323.83d290ba"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-323-83d290ba/soll-pr-323-macos-arm64"
    sha256 "2d1feac8177af1041ff49b41d02f98db44ba7f89b2ed9bb005ede871c1e48e6e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-323-83d290ba/soll-pr-323-linux-arm64"
      sha256 "2060d9bb7f420b343f8740c35a96d5e2f8db30067f55500760a1c3b3eeee619f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-323-83d290ba/soll-pr-323-linux-x64"
      sha256 "393b32abd722b61615def272cee838162bc8bcae48ac8876904c513ae857f196"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-323"
  end

  def caveats
    <<~EOS
      Experimental build from PR #323.
      Do not use in production. The binary is installed as
      `soll-pr-323` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-323", "--help"
  end
end
