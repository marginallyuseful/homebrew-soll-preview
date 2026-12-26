class SollPr285 < Formula
  desc "Soll preview build (PR #285)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.285.050088a4"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-285-050088a4/soll-pr-285-macos-arm64"
    sha256 "0521605c4cd7961054443c4c3173ced20fab793908488df0377f73a7cd915c20"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-285-050088a4/soll-pr-285-linux-arm64"
      sha256 "ec677866cce128404d98c64a65309a9ed81452723b571f0ed8707b24b46799a6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-285-050088a4/soll-pr-285-linux-x64"
      sha256 "df15d24ca9d2eae9aaedf29988812b873aafc47e3d863b2a68a53c19e3582a22"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-285"
  end

  def caveats
    <<~EOS
      Experimental build from PR #285.
      Do not use in production. The binary is installed as
      `soll-pr-285` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-285", "--help"
  end
end
