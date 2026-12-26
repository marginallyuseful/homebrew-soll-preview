class SollPr288 < Formula
  desc "Soll preview build (PR #288)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.288.facfeec7"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-288-facfeec7/soll-pr-288-macos-arm64"
    sha256 "1ecbd4ae74e4994a02fa2b8b8c2e246813e965df90f9c129e52f9b37e4dd9f7c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-288-facfeec7/soll-pr-288-linux-arm64"
      sha256 "e61edcafeaee690e1289ee6da6e6873fcaf7b3cdc61e17bcdae9a93709568a7f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-288-facfeec7/soll-pr-288-linux-x64"
      sha256 "9f37c1e4913ee3f1e970a31d0c621fb14cb16394299dfce4ab46b7b756fc003f"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-288"
  end

  def caveats
    <<~EOS
      Experimental build from PR #288.
      Do not use in production. The binary is installed as
      `soll-pr-288` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-288", "--help"
  end
end
