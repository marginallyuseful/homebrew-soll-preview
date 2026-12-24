class SollPr257 < Formula
  desc "Soll preview build (PR #257)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.257.161ab53a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-257-161ab53a/soll-pr-257-macos-arm64"
    sha256 "6761f35356a3d46672c125f4a4043d44bf0955034f2e9cf8da65275a85f84c5e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-257-161ab53a/soll-pr-257-linux-arm64"
      sha256 "3391b47fe7e09702a630ec361c45e14b461acea6e8b46b86d33dc5404f5eb5eb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-257-161ab53a/soll-pr-257-linux-x64"
      sha256 "38faa50c950eedc122e18eca272031fd233ef38736156a1529be407aecca88cb"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-257"
  end

  def caveats
    <<~EOS
      Experimental build from PR #257.
      Do not use in production. The binary is installed as
      `soll-pr-257` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-257", "--help"
  end
end
