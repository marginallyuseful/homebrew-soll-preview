class SollPr150 < Formula
  desc "Soll preview build (PR #150)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.150.ef13f5aa"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-150-ef13f5aa/soll-pr-150-macos-arm64"
    sha256 "ea88fdf92a95cee25070d831c3c759b7c43531151aaab49632911899336257a5"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-150-ef13f5aa/soll-pr-150-linux-arm64"
      sha256 "0354bf1942643763a93d23f2be134c26dcc3726df035826a764e2d4c35176845"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-150-ef13f5aa/soll-pr-150-linux-x64"
      sha256 "60576b80ab9f030cd7964dc4a451265749c589f69cb9f0bd7695c5f5ad1a93c3"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-150"
  end

  def caveats
    <<~EOS
      Experimental build from PR #150.
      Do not use in production. The binary is installed as
      `soll-pr-150` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-150", "--help"
  end
end
