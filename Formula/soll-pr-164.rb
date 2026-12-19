class SollPr164 < Formula
  desc "Soll preview build (PR #164)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.164.9518b42f"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-164-9518b42f/soll-pr-164-macos-arm64"
    sha256 "7d9095be066642a7ba4716043eb927a7e8808c54a6fe7064e006a550e3a6ea2e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-164-9518b42f/soll-pr-164-linux-arm64"
      sha256 "3ad8728b2dc10b0284f056821e4e321d05e988bf84a66bdd73f8986f54f63cc4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-164-9518b42f/soll-pr-164-linux-x64"
      sha256 "6ee5f75e015050ad55155543e077f5bfb9edf73808bc151026d2dbc0d5e08582"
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
