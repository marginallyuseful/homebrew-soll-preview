class SollPr155 < Formula
  desc "Soll preview build (PR #155)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.155.a0eaa898"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-155-a0eaa898/soll-pr-155-macos-arm64"
    sha256 "55c11096ef82c0cc615368de9d92423bb4ffd482775629bf15c7b5c67b34a0e0"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-155-a0eaa898/soll-pr-155-linux-arm64"
      sha256 "1de4bd1eeada7812fe285c056da2094287b4c7852e26807af18b69b3ce997c07"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-155-a0eaa898/soll-pr-155-linux-x64"
      sha256 "6fa130a5d3befb44a9600275b05cae8a5f657170f255bbc3649f94400e020c15"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-155"
  end

  def caveats
    <<~EOS
      Experimental build from PR #155.
      Do not use in production. The binary is installed as
      `soll-pr-155` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-155", "--help"
  end
end
