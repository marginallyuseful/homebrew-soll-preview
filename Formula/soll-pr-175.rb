class SollPr175 < Formula
  desc "Soll preview build (PR #175)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.175.5061b1ce"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-175-5061b1ce/soll-pr-175-macos-arm64"
    sha256 "8fac616e04ccfeca8628294e1890fcaaf2e1a392fb547794ce31d86fbe865af5"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-175-5061b1ce/soll-pr-175-linux-arm64"
      sha256 "f625f86b216851c1ff85d6108ce47ecd3e336364a1a06e6fe67dddc14287d6c4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-175-5061b1ce/soll-pr-175-linux-x64"
      sha256 "98a844bb22e5c25b1a806071f81e6c3c755d1977fe9ad7647397b061ddbdba52"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-175"
  end

  def caveats
    <<~EOS
      Experimental build from PR #175.
      Do not use in production. The binary is installed as
      `soll-pr-175` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-175", "--help"
  end
end
