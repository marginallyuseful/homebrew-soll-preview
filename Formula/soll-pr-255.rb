class SollPr255 < Formula
  desc "Soll preview build (PR #255)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.255.cab79d25"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-cab79d25/soll-pr-255-macos-arm64"
    sha256 "a86a15b7e06f55b84bd29027d74b513f2a35bae3de9bf6f236b62228e87a49f0"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-cab79d25/soll-pr-255-linux-arm64"
      sha256 "95a2ba8c257c6e8ead23527757fb0bd97f9e2fb9fcf02c6538f8610a89b2f4c4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-cab79d25/soll-pr-255-linux-x64"
      sha256 "10ffb97d9e6a8113e2d38bdce485dd3cd492137be56a99b05d5e685d755afbaa"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-255"
  end

  def caveats
    <<~EOS
      Experimental build from PR #255.
      Do not use in production. The binary is installed as
      `soll-pr-255` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-255", "--help"
  end
end
