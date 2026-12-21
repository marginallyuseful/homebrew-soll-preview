class SollPr238 < Formula
  desc "Soll preview build (PR #238)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.238.2505e320"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-238-2505e320/soll-pr-238-macos-arm64"
    sha256 "2cce173ed21e7dab8f92d41ce0fd565e4f9aa507d9a576949cf516ca0b8a6070"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-238-2505e320/soll-pr-238-linux-arm64"
      sha256 "8a35923f1a0604301192f8907e29136decc70d9059be92c2c772e6ff9220a9b3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-238-2505e320/soll-pr-238-linux-x64"
      sha256 "9f3dd04c2c2e0e9017599d549cfa18186db4bc104da085a13a8fcdd7f439c6e8"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-238"
  end

  def caveats
    <<~EOS
      Experimental build from PR #238.
      Do not use in production. The binary is installed as
      `soll-pr-238` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-238", "--help"
  end
end
