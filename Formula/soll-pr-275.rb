class SollPr275 < Formula
  desc "Soll preview build (PR #275)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.275.6c657dcb"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-275-6c657dcb/soll-pr-275-macos-arm64"
    sha256 "370893ec791fd6b281995d165bae00f65cff7538dcfec0f2c74e81af5f0c23ff"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-275-6c657dcb/soll-pr-275-linux-arm64"
      sha256 "9b65f2a1a2e990369162df18ac3128281ac32d8cfc7c3aec1d6c5111039966f1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-275-6c657dcb/soll-pr-275-linux-x64"
      sha256 "b5fedc0a1a930295594b478eaa91d28c04aa85b9cbfe04a06930bf4a464eebed"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-275"
  end

  def caveats
    <<~EOS
      Experimental build from PR #275.
      Do not use in production. The binary is installed as
      `soll-pr-275` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-275", "--help"
  end
end
