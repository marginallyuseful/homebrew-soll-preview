class SollPr147 < Formula
  desc "Soll preview build (PR #147)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.147.1ef8fe69"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-1ef8fe69/soll-pr-147-macos-arm64"
    sha256 "f407353a7ba13a5b727fee913230a81f0a4b03c5ab2669a3bc7b212e1550b2a9"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-1ef8fe69/soll-pr-147-linux-arm64"
      sha256 "1e31b999b832d3e468c12c4ed7394a91eb721ae54ac0791428b216008953d37f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-1ef8fe69/soll-pr-147-linux-x64"
      sha256 "7816fb5d36bcfc04024a319df56870686810d5c44e10c0372d8dc80567d737c2"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-147"
  end

  def caveats
    <<~EOS
      Experimental build from PR #147.
      Do not use in production. The binary is installed as
      `soll-pr-147` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-147", "--help"
  end
end
