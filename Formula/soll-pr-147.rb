class SollPr147 < Formula
  desc "Soll preview build (PR #147)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.147.b8162c62"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-b8162c62/soll-pr-147-macos-arm64"
    sha256 "ce34c705f40f0967cf7701762f7c8cf5dde16c4e19fb0351dfc098ff470d4cd5"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-b8162c62/soll-pr-147-linux-arm64"
      sha256 "90d25c176393ce5673c0dd98cbeb01129ffd55f2cac70c46c3ed8491cee542ad"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-b8162c62/soll-pr-147-linux-x64"
      sha256 "c26a475f9ba74af6388f07354a1acf60bfda6fd01aa6555cd43c1cde111c6ede"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-147"
  end

  def caveats
    <<~EOS
      Experimental build from PR #147.
      Do not use in production. The binary is installed as
      `soll-pr-147` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-147", "--help"
  end
end
