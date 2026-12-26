class SollPr293 < Formula
  desc "Soll preview build (PR #293)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.293.610489ca"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-293-610489ca/soll-pr-293-macos-arm64"
    sha256 "797f3a746d417352045e86723b39c8066deb62e868413e6297125dc95f0ce52f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-293-610489ca/soll-pr-293-linux-arm64"
      sha256 "1fc3411eca5da0f102a231a0c17aad9a596090de5976da02bdc39203fe8237b2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-293-610489ca/soll-pr-293-linux-x64"
      sha256 "2c6bdd14d5a3384d16f0255cc9da98921d6c107999d42fe61389fd9adaa48844"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-293"
  end

  def caveats
    <<~EOS
      Experimental build from PR #293.
      Do not use in production. The binary is installed as
      `soll-pr-293` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-293", "--help"
  end
end
