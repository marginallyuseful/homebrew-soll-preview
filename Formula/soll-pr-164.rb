class SollPr164 < Formula
  desc "Soll preview build (PR #164)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.164.00be2918"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-164-00be2918/soll-pr-164-macos-arm64"
    sha256 "c567d121ceb671527eee03de9cdd05cfa3842d384433146e4c09826630263f4d"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-164-00be2918/soll-pr-164-linux-arm64"
      sha256 "cfb8aefaeec63d628da29cbb4f24db6e85c57ba9d198ab0c2577c0bc374ad11e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-164-00be2918/soll-pr-164-linux-x64"
      sha256 "fa6551fa2506fcf47ca2a2085763d459e6833e29818ab722623e847d658571c3"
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
