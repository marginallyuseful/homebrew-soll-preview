class SollPr317 < Formula
  desc "Soll preview build (PR #317)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.317.639fe3a3"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-317-639fe3a3/soll-pr-317-macos-arm64"
    sha256 "647747149fd1712104809a0fb8bd71d18d8fc0af5642741bb13e2b89baf05eb5"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-317-639fe3a3/soll-pr-317-linux-arm64"
      sha256 "bad6e5bce967707ed287a02046569049589625705528f0a0acf350c8a2863561"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-317-639fe3a3/soll-pr-317-linux-x64"
      sha256 "fd2e58a5a2e101d417886abf37c128123bc4660c2950cec4607e0c908fa61135"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-317"
  end

  def caveats
    <<~EOS
      Experimental build from PR #317.
      Do not use in production. The binary is installed as
      `soll-pr-317` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-317", "--help"
  end
end
