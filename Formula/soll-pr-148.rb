class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.a32081db"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-a32081db/soll-pr-148-macos-arm64"
    sha256 "1e38447eb511ff56c7adff70e6171f7d9cf41a2bf83c03be44a78ae5ee70a6a2"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-a32081db/soll-pr-148-linux-arm64"
      sha256 "9d51169d59919f6a4584ade9a10466c868cd7dc913f476d61100ec48c2ab0c71"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-a32081db/soll-pr-148-linux-x64"
      sha256 "f9a0c4fe8dc6714d2e50f62915f05d743bf668f54994f8169dee6e3491f83c01"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-148"
  end

  def caveats
    <<~EOS
      Experimental build from PR #148.
      Do not use in production. The binary is installed as
      `soll-pr-148` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-148", "--help"
  end
end
