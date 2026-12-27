class SollPr321 < Formula
  desc "Soll preview build (PR #321)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.321.afd3f8c3"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-321-afd3f8c3/soll-pr-321-macos-arm64"
    sha256 "8f4a70ae2d57c027cfff4a9a588a4c1494205dad39c663f1c2b4280c438e760a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-321-afd3f8c3/soll-pr-321-linux-arm64"
      sha256 "d9925a656fdac822be2c439b8589780e78126bf175c1b8875d8b489b22329fa9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-321-afd3f8c3/soll-pr-321-linux-x64"
      sha256 "8e260ee4422ef9b220ce7d518ac4dee4694a2a3426f61bd544e7f505f50e0304"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-321"
  end

  def caveats
    <<~EOS
      Experimental build from PR #321.
      Do not use in production. The binary is installed as
      `soll-pr-321` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-321", "--help"
  end
end
