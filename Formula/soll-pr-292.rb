class SollPr292 < Formula
  desc "Soll preview build (PR #292)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.292.cad46388"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-292-cad46388/soll-pr-292-macos-arm64"
    sha256 "7c00674f16d28deba2f392c1bf59416f4494e5924b2eba1f0ddc1de23653696a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-292-cad46388/soll-pr-292-linux-arm64"
      sha256 "6ae6c79a372f53776070ee33575439e364acda8a875e43733a65135c445c84e7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-292-cad46388/soll-pr-292-linux-x64"
      sha256 "9c1671620673e0748d91c15fdecdc14bba1155e3a04e79c53b3753b44dc68fe0"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-292"
  end

  def caveats
    <<~EOS
      Experimental build from PR #292.
      Do not use in production. The binary is installed as
      `soll-pr-292` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-292", "--help"
  end
end
