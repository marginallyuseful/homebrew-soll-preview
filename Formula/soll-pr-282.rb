class SollPr282 < Formula
  desc "Soll preview build (PR #282)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.282.0b4755f3"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-282-0b4755f3/soll-pr-282-macos-arm64"
    sha256 "cfbaac383405372635296d0a735345843194eb42b84c599aeacf887a5ce4d4a4"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-282-0b4755f3/soll-pr-282-linux-arm64"
      sha256 "04968e73bddc7ba345ba865797ffb7f9ca0964bf89ffa9b33907648bda8839aa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-282-0b4755f3/soll-pr-282-linux-x64"
      sha256 "6b521f6bf4ce11ffa0c97f708f84a17d4e37aa136cb117e2a792994230498350"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-282"
  end

  def caveats
    <<~EOS
      Experimental build from PR #282.
      Do not use in production. The binary is installed as
      `soll-pr-282` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-282", "--help"
  end
end
