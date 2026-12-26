class SollPr319 < Formula
  desc "Soll preview build (PR #319)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.319.42bb062b"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-319-42bb062b/soll-pr-319-macos-arm64"
    sha256 "6161021e5488289546f3809aa3e518e518ecea027c34b9f141d9d62fa62bb023"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-319-42bb062b/soll-pr-319-linux-arm64"
      sha256 "b57f0f504e58417ca94178dbb485c957d7fde7ebfa8deb611ea3ce488808ab28"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-319-42bb062b/soll-pr-319-linux-x64"
      sha256 "977df2b76ade6d18bd3a117ccdf00747ba7373441bb4bdc78b30d82d5dfa1157"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-319"
  end

  def caveats
    <<~EOS
      Experimental build from PR #319.
      Do not use in production. The binary is installed as
      `soll-pr-319` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-319", "--help"
  end
end
