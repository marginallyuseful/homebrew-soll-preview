class SollPr308 < Formula
  desc "Soll preview build (PR #308)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.308.3afd836d"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-308-3afd836d/soll-pr-308-macos-arm64"
    sha256 "eb17a4d0271134061ea5e1d4c9e4847209bf30ae36c8a6d533396e5f688989da"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-308-3afd836d/soll-pr-308-linux-arm64"
      sha256 "1630a39812bc532e741a06bba0d102b1886d64dc1503289f086fbbe40eb9e9e9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-308-3afd836d/soll-pr-308-linux-x64"
      sha256 "d91451750bb96684a598add484418578066753450b3c160cbf20dd79114fa261"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-308"
  end

  def caveats
    <<~EOS
      Experimental build from PR #308.
      Do not use in production. The binary is installed as
      `soll-pr-308` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-308", "--help"
  end
end
