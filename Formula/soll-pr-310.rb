class SollPr310 < Formula
  desc "Soll preview build (PR #310)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.310.cfebeca7"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-310-cfebeca7/soll-pr-310-macos-arm64"
    sha256 "406f2122e7c6f1cf61838be270eec8cb6c033274009c1ad98e322512b243b5a6"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-310-cfebeca7/soll-pr-310-linux-arm64"
      sha256 "31d01e160b72a2c5a6846f46e79e96bd23388c3a1794a79d541b9831d0f15a4d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-310-cfebeca7/soll-pr-310-linux-x64"
      sha256 "5a2215809a3ac8f475c5d9d42217596155a884eab09f7077b9ba0ff58028b0a1"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-310"
  end

  def caveats
    <<~EOS
      Experimental build from PR #310.
      Do not use in production. The binary is installed as
      `soll-pr-310` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-310", "--help"
  end
end
