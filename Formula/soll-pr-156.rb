class SollPr156 < Formula
  desc "Soll preview build (PR #156)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.156.ffc20194"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-156-ffc20194/soll-pr-156-macos-arm64"
    sha256 "044abcf9016b59fecc4d5d23b91e1b6ac21f9ce923d6349ad9472f1b4311e4ac"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-156-ffc20194/soll-pr-156-linux-arm64"
      sha256 "943753684d10e4dab6868e66b90bf1623ae4104b70f68db90db444c8f0000b56"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-156-ffc20194/soll-pr-156-linux-x64"
      sha256 "77a821ab26d447a11357e2a20cd4942cd71e13ed8e3e6687001eddf61085647e"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-156"
  end

  def caveats
    <<~EOS
      Experimental build from PR #156.
      Do not use in production. The binary is installed as
      `soll-pr-156` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-156", "--help"
  end
end
