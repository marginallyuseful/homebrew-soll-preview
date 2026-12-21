class SollPr251 < Formula
  desc "Soll preview build (PR #251)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.251.cb0b6ea8"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-251-cb0b6ea8/soll-pr-251-macos-arm64"
    sha256 "a2a3dad973ba66c642ac8121cb437d717fe32aa520c4d1c758897d8bb5e907fd"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-251-cb0b6ea8/soll-pr-251-linux-arm64"
      sha256 "f26b3267ce587069d41db943251042a53b3d0a0b5cf5bc3731e9cc35fd00556c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-251-cb0b6ea8/soll-pr-251-linux-x64"
      sha256 "b1bed5ff19bb9c06ddf936afa0c88bd42f504cc81eb8275e1133984decd82a15"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-251"
  end

  def caveats
    <<~EOS
      Experimental build from PR #251.
      Do not use in production. The binary is installed as
      `soll-pr-251` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-251", "--help"
  end
end
