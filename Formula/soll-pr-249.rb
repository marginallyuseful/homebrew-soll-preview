class SollPr249 < Formula
  desc "Soll preview build (PR #249)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.249.b3692206"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-249-b3692206/soll-pr-249-macos-arm64"
    sha256 "0b53c1ec74bed7f37570b8eb0e861255dbc29500610aadfaeed43dcc2965dd4c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-249-b3692206/soll-pr-249-linux-arm64"
      sha256 "0da2c2fa95fdc4c78d855f3d52da83349df49a205d9640b8d87c191de48ad82c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-249-b3692206/soll-pr-249-linux-x64"
      sha256 "93887a530eed91914d4663e63af916797025fea05aa4150ad84576cc45061c84"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-249"
  end

  def caveats
    <<~EOS
      Experimental build from PR #249.
      Do not use in production. The binary is installed as
      `soll-pr-249` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-249", "--help"
  end
end
