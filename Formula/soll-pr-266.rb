class SollPr266 < Formula
  desc "Soll preview build (PR #266)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.266.fac84256"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-266-fac84256/soll-pr-266-macos-arm64"
    sha256 "5e6b6a7abf8a09e1e8211865c8be184259069a68bab37441eb1872df93964cfc"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-266-fac84256/soll-pr-266-linux-arm64"
      sha256 "fd0a032ed8d4f07eb7a457fa192da21707792257c80a8730baf76e9b7b7c5ad3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-266-fac84256/soll-pr-266-linux-x64"
      sha256 "8cb2c6f3845a39b61339fae1864e6d9a757447a8e6a407c661f918e53b046b0a"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-266"
  end

  def caveats
    <<~EOS
      Experimental build from PR #266.
      Do not use in production. The binary is installed as
      `soll-pr-266` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-266", "--help"
  end
end
