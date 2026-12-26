class SollPr276 < Formula
  desc "Soll preview build (PR #276)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.276.5d856716"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-276-5d856716/soll-pr-276-macos-arm64"
    sha256 "51f9d582463a6774c08aaa354e0f41fa7b361b6b67d83d2d87e4eda2863a2f52"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-276-5d856716/soll-pr-276-linux-arm64"
      sha256 "169f9d640706087e46bd0354aa6fd980c8089609604a9cf05f6f5a448a2be465"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-276-5d856716/soll-pr-276-linux-x64"
      sha256 "b4ae10e6fd1da41ef41cef754fbb4fd9ca09064cf394f1547179ca83a18411a7"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-276"
  end

  def caveats
    <<~EOS
      Experimental build from PR #276.
      Do not use in production. The binary is installed as
      `soll-pr-276` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-276", "--help"
  end
end
