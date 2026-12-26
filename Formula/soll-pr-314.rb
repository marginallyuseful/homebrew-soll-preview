class SollPr314 < Formula
  desc "Soll preview build (PR #314)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.314.283f67fd"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-314-283f67fd/soll-pr-314-macos-arm64"
    sha256 "23154e1449b0e85e503648dcc9dabf4b97bc3ff844f2f24a99ce39427dc782d7"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-314-283f67fd/soll-pr-314-linux-arm64"
      sha256 "757cfd67aa28d6161b6e0890ef53d561bcd21457b7f913274b31963c5a04bd76"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-314-283f67fd/soll-pr-314-linux-x64"
      sha256 "c03a27015eca58e9e7cb46cb16bd22162d727a8e923b15d3f05fc4eab2db3f81"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-314"
  end

  def caveats
    <<~EOS
      Experimental build from PR #314.
      Do not use in production. The binary is installed as
      `soll-pr-314` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-314", "--help"
  end
end
