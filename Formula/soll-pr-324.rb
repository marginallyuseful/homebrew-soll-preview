class SollPr324 < Formula
  desc "Soll preview build (PR #324)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.324.58a1d765"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-324-58a1d765/soll-pr-324-macos-arm64"
    sha256 "e06a00bb3a4768400b0894a5ce7020d7fb7d58e94dfb56758643fdc8b017d759"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-324-58a1d765/soll-pr-324-linux-arm64"
      sha256 "829cb233d50df73c724d627b25c5ca8129e6210aa5026a1205f07491e44efd36"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-324-58a1d765/soll-pr-324-linux-x64"
      sha256 "baf27f7052984f48459cbb0f0c0b7a2c892bea76322acda5807178da3a177b8c"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-324"
  end

  def caveats
    <<~EOS
      Experimental build from PR #324.
      Do not use in production. The binary is installed as
      `soll-pr-324` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-324", "--help"
  end
end
