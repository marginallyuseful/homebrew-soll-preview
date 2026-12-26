class SollPr321 < Formula
  desc "Soll preview build (PR #321)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.321.27543b6f"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-321-27543b6f/soll-pr-321-macos-arm64"
    sha256 "3e525cd703e6ee624ddcb4d558bbbe97a9d1f672c72b8b2c31991c4fb80174c6"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-321-27543b6f/soll-pr-321-linux-arm64"
      sha256 "619b8fac55a3e301cdf094153f14fd4a69fb1a1dc5c729c0910838a1f3668b29"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-321-27543b6f/soll-pr-321-linux-x64"
      sha256 "1a8468a11af0daa0761a50def4647049ffb494c7d6d5db3a102bf5e0a234cbdf"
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
