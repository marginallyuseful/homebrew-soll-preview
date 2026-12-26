class SollPr286 < Formula
  desc "Soll preview build (PR #286)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.286.cb6b267d"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-286-cb6b267d/soll-pr-286-macos-arm64"
    sha256 "241c98d54e6b6d230cc91867197a6d42856a7852d515f65cc9a3dee8ecd4a4f7"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-286-cb6b267d/soll-pr-286-linux-arm64"
      sha256 "f66a4c7d58591bc994c5416fc2414d1d727e8e14e49f294e3d66d6536ae318c5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-286-cb6b267d/soll-pr-286-linux-x64"
      sha256 "0aa25e38be8100503213a93aaaae475e312ecebe6a7d39ebf9740e352c98607f"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-286"
  end

  def caveats
    <<~EOS
      Experimental build from PR #286.
      Do not use in production. The binary is installed as
      `soll-pr-286` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-286", "--help"
  end
end
