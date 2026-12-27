class SollPr263 < Formula
  desc "Soll preview build (PR #263)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.263.8d2b10fd"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-8d2b10fd/soll-pr-263-macos-arm64"
    sha256 "b81b8887b00469001033f777d2146d71352492ab4f7d35cc0031c72a0bef8b60"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-8d2b10fd/soll-pr-263-linux-arm64"
      sha256 "9ea3a80295fe9883c4299bb3a04033dbd152f5c2ed99707a6eb4f75f5769c364"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-8d2b10fd/soll-pr-263-linux-x64"
      sha256 "0894486567415b34f07c98666b25ab6468c9e974b4f06f2ac53b404c6979700d"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-263"
  end

  def caveats
    <<~EOS
      Experimental build from PR #263.
      Do not use in production. The binary is installed as
      `soll-pr-263` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-263", "--help"
  end
end
