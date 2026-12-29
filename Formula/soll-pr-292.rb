class SollPr292 < Formula
  desc "Soll preview build (PR #292)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.292.52de3781"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-292-52de3781/soll-pr-292-macos-arm64"
    sha256 "cf799fbe47b94afff43e170a0451c0906aa9a0fd30e793e9fa6e65598ada4911"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-292-52de3781/soll-pr-292-linux-arm64"
      sha256 "fc2c081f0baa2fc44050dffb92b896a5b294327527c978b4ff84975c47113fb2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-292-52de3781/soll-pr-292-linux-x64"
      sha256 "6c30ec9184abe9c110db3bf636d0b860fbfb09ced9303d2dd1f014ed1d5597d8"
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
