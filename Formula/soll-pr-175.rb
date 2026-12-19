class SollPr175 < Formula
  desc "Soll preview build (PR #175)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.175.8abdb681"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-175-8abdb681/soll-pr-175-macos-arm64"
    sha256 "db2ad91967d8ae5f18abfb994068c961da3a0c00651351760f4d2ed144a3db02"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-175-8abdb681/soll-pr-175-linux-arm64"
      sha256 "061edb86782aca4bd70b1c56af6540dc4b67065a9460bfb99850ed4b26b49e0a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-175-8abdb681/soll-pr-175-linux-x64"
      sha256 "2ffe00ece6dadd37d375b2d73b9edcddfb4b79bfaefb1b6fd936a1b6e9c0b653"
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
