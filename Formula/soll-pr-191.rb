class SollPr191 < Formula
  desc "Soll preview build (PR #191)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.191.00b52024"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-191-00b52024/soll-pr-191-macos-arm64"
    sha256 "4b68e5a8b2f441f1c1cc33e4c5549000864068b2179498f0068324a553e31d44"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-191-00b52024/soll-pr-191-linux-arm64"
      sha256 "673cc2aac142eb730547deb494fa6c6c2245e28f7f005b2c2f0d880c62607635"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-191-00b52024/soll-pr-191-linux-x64"
      sha256 "9cc7078411df1c6baa2134d02132efa7918754aa52109343965f4cc2f2b88101"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-191"
  end

  def caveats
    <<~EOS
      Experimental build from PR #191.
      Do not use in production. The binary is installed as
      `soll-pr-191` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-191", "--help"
  end
end
