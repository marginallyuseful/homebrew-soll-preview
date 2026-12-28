class SollPr263 < Formula
  desc "Soll preview build (PR #263)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.263.515c7480"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-515c7480/soll-pr-263-macos-arm64"
    sha256 "332e6613babbf335c4f375e1944d7b6a98c75a013d95299d1a500e3d0dbbb3a7"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-515c7480/soll-pr-263-linux-arm64"
      sha256 "ecffbb36cc8409c0cefee412d196aeaaca1719eb672d71521559f29346d1e781"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-515c7480/soll-pr-263-linux-x64"
      sha256 "3efe2dbc9133c21fd2afe21641b2d82d6ed696a332097ca54fef8a7d9f32a61d"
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
