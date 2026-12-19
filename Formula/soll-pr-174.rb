class SollPr174 < Formula
  desc "Soll preview build (PR #174)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.174.8cd9d4d5"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-174-8cd9d4d5/soll-pr-174-macos-arm64"
    sha256 "5d1a09772b2fc0f5af3f4d93354f98ea3ee71572c12f80172eba8599dd6c393d"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-174-8cd9d4d5/soll-pr-174-linux-arm64"
      sha256 "11b11caeefff20647f2988b503eecb1b880fdbb73ff8ba81e7dae24a5ca4b3c5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-174-8cd9d4d5/soll-pr-174-linux-x64"
      sha256 "a75a75a18a297b58a3bc4506693d30aa26506d913a41c47b01f5ddebb4e529f0"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-174"
  end

  def caveats
    <<~EOS
      Experimental build from PR #174.
      Do not use in production. The binary is installed as
      `soll-pr-174` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-174", "--help"
  end
end
