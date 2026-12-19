class SollPr164 < Formula
  desc "Soll preview build (PR #164)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.164.63347dfa"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-164-63347dfa/soll-pr-164-macos-arm64"
    sha256 "b41fc66d7415bb31d20a4481266936b59a551e7ec570945301a8072dd81dfba0"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-164-63347dfa/soll-pr-164-linux-arm64"
      sha256 "24178ea8ec2450505c8da9f948e8ab8b87a114cc7b276a876015f0f6b6ee58f5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-164-63347dfa/soll-pr-164-linux-x64"
      sha256 "a5510ad01d1a95fdde881a11150ddd1e2102078b6072e6b16f718e1998690315"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-164"
  end

  def caveats
    <<~EOS
      Experimental build from PR #164.
      Do not use in production. The binary is installed as
      `soll-pr-164` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-164", "--help"
  end
end
