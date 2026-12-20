class SollPr196 < Formula
  desc "Soll preview build (PR #196)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.196.a983feb3"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-196-a983feb3/soll-pr-196-macos-arm64"
    sha256 "49a79de0e5fddc83eb83cc8567b48231d9952b7ae49f6cb1fc6616f2f061fd07"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-196-a983feb3/soll-pr-196-linux-arm64"
      sha256 "7c0dc4658b51d43e1106a58b9d14a936fa05b85c80d07393268351a25a436256"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-196-a983feb3/soll-pr-196-linux-x64"
      sha256 "f9f59e6803ac6c301ec40823258da63c66a008dc276325aeba367673ab6dc767"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-196"
  end

  def caveats
    <<~EOS
      Experimental build from PR #196.
      Do not use in production. The binary is installed as
      `soll-pr-196` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-196", "--help"
  end
end
