class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.5db2e3d8"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-5db2e3d8/soll-pr-148-macos-arm64"
    sha256 "41d83335cf2ab71a5c43043006a2e2a3759bf80aea4e595635d52634395f8ef7"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-5db2e3d8/soll-pr-148-linux-arm64"
      sha256 "cfd24cc5cbc1dc9296cb85049173189f7f15e0038e04397d9af74d1c87c6a05e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-5db2e3d8/soll-pr-148-linux-x64"
      sha256 "b8f2b94518a10d5db9d68b3f30bb16ea7e856e281351149f4c5648cea2b26190"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-148"
  end

  def caveats
    <<~EOS
      Experimental build from PR #148.
      Do not use in production. The binary is installed as
      `soll-pr-148` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-148", "--help"
  end
end
