class SollPr316 < Formula
  desc "Soll preview build (PR #316)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.316.3403e978"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-3403e978/soll-pr-316-macos-arm64"
    sha256 "b4b9f61a2fca30298ab65ba8d59b5da50025877dd4b2c63a4a7da6c14e5f9e28"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-3403e978/soll-pr-316-linux-arm64"
      sha256 "596fbefd9dc3235000ee84e13b21335123c2aed76579776f9448066130fe0231"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-3403e978/soll-pr-316-linux-x64"
      sha256 "5045f5a19e190ff97deadff8df3149185e8a5c1c286cfb1865674f21afa3356b"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-316"
  end

  def caveats
    <<~EOS
      Experimental build from PR #316.
      Do not use in production. The binary is installed as
      `soll-pr-316` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-316", "--help"
  end
end
