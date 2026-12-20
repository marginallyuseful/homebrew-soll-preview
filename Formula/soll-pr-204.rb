class SollPr204 < Formula
  desc "Soll preview build (PR #204)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.204.4a677bee"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-204-4a677bee/soll-pr-204-macos-arm64"
    sha256 "77a69af0837b038443d318330f1c57a3ed8f59a344fa430ceaf3cf10f104e9e2"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-204-4a677bee/soll-pr-204-linux-arm64"
      sha256 "d114a940b7af9ea0764bc43b7141fc5dcffda1870ecee87ead4199972c6f3bef"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-204-4a677bee/soll-pr-204-linux-x64"
      sha256 "508700d1711fbd4f550593333bdb558dfc6fc98197c3264ec7c74a87fb647c9d"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-204"
  end

  def caveats
    <<~EOS
      Experimental build from PR #204.
      Do not use in production. The binary is installed as
      `soll-pr-204` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-204", "--help"
  end
end
