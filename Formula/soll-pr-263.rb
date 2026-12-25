class SollPr263 < Formula
  desc "Soll preview build (PR #263)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.263.6af5fcb0"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-6af5fcb0/soll-pr-263-macos-arm64"
    sha256 "f4f7962d7306b58174573266af862a929d82d6ce862c12ab58522b0886988888"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-6af5fcb0/soll-pr-263-linux-arm64"
      sha256 "bde7f26f859588bf7589abaaf46e0ef07567dd17ba62fee3fe6cece38465b756"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-6af5fcb0/soll-pr-263-linux-x64"
      sha256 "ec1b38e9a58323f347d1b4ec7609c922f15557a0fa5b5c146a4637c2ed55b567"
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
