class SollPr292 < Formula
  desc "Soll preview build (PR #292)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.292.98b2b396"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-292-98b2b396/soll-pr-292-macos-arm64"
    sha256 "ab7d597e2e89e0f3693169e675a3ef0e0abfa5cec018a6d8d6eb08388410df72"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-292-98b2b396/soll-pr-292-linux-arm64"
      sha256 "4ef8a61e2825c158e4ace881fdee5089218d1d66ef623f9ddc29c9be722355e6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-292-98b2b396/soll-pr-292-linux-x64"
      sha256 "aa52cbf215ab4cb298199b2b7dc4f34556dece0b611a2290f21d0fd7fe4d61e6"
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
