class SollPr322 < Formula
  desc "Soll preview build (PR #322)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.322.256716ce"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-322-256716ce/soll-pr-322-macos-arm64"
    sha256 "e8075e8ea2ac3d995739126b8a3bdb844fe95e9a9e833f1f03e897d7bf329c89"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-322-256716ce/soll-pr-322-linux-arm64"
      sha256 "7c456e6c1e6f055e9ee34344c14d881c3d407a8ad91afd278f3a174f11a8457e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-322-256716ce/soll-pr-322-linux-x64"
      sha256 "f77d314c2aa10b5b78c26893056293082fa4f79c1153eaf51d9922d3693374c4"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-322"
  end

  def caveats
    <<~EOS
      Experimental build from PR #322.
      Do not use in production. The binary is installed as
      `soll-pr-322` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-322", "--help"
  end
end
