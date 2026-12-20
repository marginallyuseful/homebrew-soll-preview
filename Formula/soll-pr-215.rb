class SollPr215 < Formula
  desc "Soll preview build (PR #215)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.215.437fa61f"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-215-437fa61f/soll-pr-215-macos-arm64"
    sha256 "8f0ed1dc7a13fd9985776352285bef1dd224b7f0d47fba6589fc130e7135c159"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-215-437fa61f/soll-pr-215-linux-arm64"
      sha256 "cc937affb977ded91eb40ee48502742bce8fba1c7daf69ac9f3373b398f7b297"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-215-437fa61f/soll-pr-215-linux-x64"
      sha256 "44fe56afc999239b2a996569ec7ddbcdf9bbbd916dd597d613a9b9efea403914"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-215"
  end

  def caveats
    <<~EOS
      Experimental build from PR #215.
      Do not use in production. The binary is installed as
      `soll-pr-215` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-215", "--help"
  end
end
