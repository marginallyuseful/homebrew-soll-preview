class SollPr175 < Formula
  desc "Soll preview build (PR #175)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.175.a050445e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-175-a050445e/soll-pr-175-macos-arm64"
    sha256 "ca6b49af4269ee6c196af05e89f6810fee82da730c255043bf04adc3545f857c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-175-a050445e/soll-pr-175-linux-arm64"
      sha256 "b63fa86a4430e7d74b3bafd49d7dc5b4b4eaabd2abcf45cb17d56479d35c154b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-175-a050445e/soll-pr-175-linux-x64"
      sha256 "4e0facc70a32b89f65de00ed8bc1d0dc9ebc23bf6638cdf415a8bb80a5c658ce"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-175"
  end

  def caveats
    <<~EOS
      Experimental build from PR #175.
      Do not use in production. The binary is installed as
      `soll-pr-175` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-175", "--help"
  end
end
