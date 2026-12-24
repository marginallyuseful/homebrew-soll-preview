class SollPr255 < Formula
  desc "Soll preview build (PR #255)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.255.f09d1804"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-f09d1804/soll-pr-255-macos-arm64"
    sha256 "2f33913dbd497d9b7d7da08ee45d230a5573962f54d996010476f56838a3c979"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-f09d1804/soll-pr-255-linux-arm64"
      sha256 "81f3bef66ca134ccb016ec4fe99a3260eff964397808ad58a3ad5e2e7553ff4b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-f09d1804/soll-pr-255-linux-x64"
      sha256 "5b4f159b198bb38f991684b5d9e879fdda1ca4ff0e250bc29e2bebb546f1ec22"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-255"
  end

  def caveats
    <<~EOS
      Experimental build from PR #255.
      Do not use in production. The binary is installed as
      `soll-pr-255` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-255", "--help"
  end
end
