class SollPr311 < Formula
  desc "Soll preview build (PR #311)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.311.a701ab28"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-311-a701ab28/soll-pr-311-macos-arm64"
    sha256 "23d1f45772cbbd03eeb60257077f3d44edba88cb1e7bee7cf3414f920e3c244b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-311-a701ab28/soll-pr-311-linux-arm64"
      sha256 "08041a54ac35e745b708524fe05085a1b7ab10a89a6cf7486a7c00e21e2e4a62"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-311-a701ab28/soll-pr-311-linux-x64"
      sha256 "39271078f7a28d304e709ec3a90bfa3d62bb550f2aea6eab0a5589643c474262"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-311"
  end

  def caveats
    <<~EOS
      Experimental build from PR #311.
      Do not use in production. The binary is installed as
      `soll-pr-311` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-311", "--help"
  end
end
