class SollPr292 < Formula
  desc "Soll preview build (PR #292)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.292.84de3be8"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-292-84de3be8/soll-pr-292-macos-arm64"
    sha256 "fb6f0001d0dcad12a7a5543aec9c759b029f20cddadcc75e3892942edb9f766e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-292-84de3be8/soll-pr-292-linux-arm64"
      sha256 "f89b68db48e73ec445cf61211e461bee00d7ef1a523cd034bb343512efdac907"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-292-84de3be8/soll-pr-292-linux-x64"
      sha256 "9f5e2a04b72c37e4ce63cbf3b6fe717dd5c91e2c8e8b94ba416a30e83b859740"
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
