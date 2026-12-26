class SollPr300 < Formula
  desc "Soll preview build (PR #300)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.300.8616a3d6"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-300-8616a3d6/soll-pr-300-macos-arm64"
    sha256 "8284ddaff268ab79f34c1f8dad402992481d6041e215595e5fcdd0ac8439a66a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-300-8616a3d6/soll-pr-300-linux-arm64"
      sha256 "e6b139c789c5be79742fbf083a06e2c7f0d3ef723c540bb747edf265a938bf28"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-300-8616a3d6/soll-pr-300-linux-x64"
      sha256 "7da17e4aade2023ae62c9cb7316a9e01fc3b2b5c0da1aead9fff2732026a3519"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-300"
  end

  def caveats
    <<~EOS
      Experimental build from PR #300.
      Do not use in production. The binary is installed as
      `soll-pr-300` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-300", "--help"
  end
end
