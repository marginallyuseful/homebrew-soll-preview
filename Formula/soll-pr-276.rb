class SollPr276 < Formula
  desc "Soll preview build (PR #276)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.276.8b030f85"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-276-8b030f85/soll-pr-276-macos-arm64"
    sha256 "8c732a022e1f418e33c6c56693a02b3fffde1a3742558e2bc2bea71ae924eba2"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-276-8b030f85/soll-pr-276-linux-arm64"
      sha256 "532fe1e88ddb7d464da34861ecbfc36cf2dc80c624c39a6d095c31d52153b807"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-276-8b030f85/soll-pr-276-linux-x64"
      sha256 "f226c0d39f6794612b258aa192587f37586e84f73f76669fdf9d3c3c47c72a78"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-276"
  end

  def caveats
    <<~EOS
      Experimental build from PR #276.
      Do not use in production. The binary is installed as
      `soll-pr-276` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-276", "--help"
  end
end
