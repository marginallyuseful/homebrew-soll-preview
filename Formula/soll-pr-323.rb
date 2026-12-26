class SollPr323 < Formula
  desc "Soll preview build (PR #323)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.323.ecd2b530"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-323-ecd2b530/soll-pr-323-macos-arm64"
    sha256 "ccd20e00c6f0d2840b3d4c8c7a7e746d7dc2b36d168e85d95e56a1e38338711b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-323-ecd2b530/soll-pr-323-linux-arm64"
      sha256 "13bb60a7d9fa3798996ea4eab8a206fca8d3faa85e76e4204f61bdcb423b0fb2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-323-ecd2b530/soll-pr-323-linux-x64"
      sha256 "f099971040d4074b92af7031e02aa3c3f76e1f1060a1c198013a7a83b65b4693"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-323"
  end

  def caveats
    <<~EOS
      Experimental build from PR #323.
      Do not use in production. The binary is installed as
      `soll-pr-323` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-323", "--help"
  end
end
