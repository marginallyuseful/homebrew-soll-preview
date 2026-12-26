class SollPr284 < Formula
  desc "Soll preview build (PR #284)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.284.fd228042"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-284-fd228042/soll-pr-284-macos-arm64"
    sha256 "ed81e3f62de7e3c3f4ae1d986992a883d63dce2a62758c4a82b06aa45fe112e4"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-284-fd228042/soll-pr-284-linux-arm64"
      sha256 "d9fb8c2811f74568782390f09b23eceb9e3694ed35f4fb9498961d318997bc83"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-284-fd228042/soll-pr-284-linux-x64"
      sha256 "95854dd99117ff3ae256e06824dd49c9f006e7fc560ea33820125490831c6be8"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-284"
  end

  def caveats
    <<~EOS
      Experimental build from PR #284.
      Do not use in production. The binary is installed as
      `soll-pr-284` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-284", "--help"
  end
end
