class SollPr261 < Formula
  desc "Soll preview build (PR #261)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.261.03e37eb7"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-261-03e37eb7/soll-pr-261-macos-arm64"
    sha256 "7254d7755ffa345e6adee7db0ad2851d55fc9bbff960e2beacf6d06c5e8f7ba3"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-261-03e37eb7/soll-pr-261-linux-arm64"
      sha256 "ebbf57bf465819f87c2df38174ad269fbdf0bbd49c1355075f22ff62d24bd13b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-261-03e37eb7/soll-pr-261-linux-x64"
      sha256 "b9f99871861a746d05ee5f65076f905e33de028b1e8b2c07bfc59da6308eed01"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-261"
  end

  def caveats
    <<~EOS
      Experimental build from PR #261.
      Do not use in production. The binary is installed as
      `soll-pr-261` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-261", "--help"
  end
end
