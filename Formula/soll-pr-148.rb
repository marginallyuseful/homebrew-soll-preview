class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.ae80f9cd"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-ae80f9cd/soll-pr-148-macos-arm64"
    sha256 "66b2abcd1e28d49c32ed1e3f0b01c0a232cdf56789e827840189f8ec50a98058"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-ae80f9cd/soll-pr-148-linux-arm64"
      sha256 "8ae3defa6140b7a8ee54efda77ea2e856f4966132f5a3a7581df22ac8e93389e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-ae80f9cd/soll-pr-148-linux-x64"
      sha256 "7c6ec227918d32fc2d9791b994d0758f887bd70f54090dceb804df3ec90d9519"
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
