class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.518c0ab9"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-518c0ab9/soll-pr-148-macos-arm64"
    sha256 "4843107e08cab67e3e85543650501b52ae9e9f9742f9aece2e69bc84d7f667f5"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-518c0ab9/soll-pr-148-linux-arm64"
      sha256 "3356f7ed6f9d82f3977d5d038b1f498b3ad207cf3ba0f874786425d1137ac284"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-518c0ab9/soll-pr-148-linux-x64"
      sha256 "739bffab8b39a86c8bade7d9c7872da7fc77d0c5f3e55570797fb808fa59d3d3"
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
