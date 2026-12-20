class SollPr170 < Formula
  desc "Soll preview build (PR #170)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.170.1a771c1d"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-1a771c1d/soll-pr-170-macos-arm64"
    sha256 "52db7931dd8d598fce9aaa1b145a4d28c59c0bde12d185fc331ea30d02d5b77f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-1a771c1d/soll-pr-170-linux-arm64"
      sha256 "6b06998151be8e853c57f268d01e4f4619174aaeb448947350dd1734e7cb982d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-1a771c1d/soll-pr-170-linux-x64"
      sha256 "b928ef295d0fe52e7ddcc2e2a0bc97f199eacf3be416268c80d8f84ef80a06eb"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-170"
  end

  def caveats
    <<~EOS
      Experimental build from PR #170.
      Do not use in production. The binary is installed as
      `soll-pr-170` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-170", "--help"
  end
end
