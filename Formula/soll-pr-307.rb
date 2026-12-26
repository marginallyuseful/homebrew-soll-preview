class SollPr307 < Formula
  desc "Soll preview build (PR #307)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.307.bf6f078e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-307-bf6f078e/soll-pr-307-macos-arm64"
    sha256 "f2efcdcea536c7a4ac436962c5ceab6c17ba075c80fc41ed61a3c4f61cad146a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-307-bf6f078e/soll-pr-307-linux-arm64"
      sha256 "efd8b7da6b7a8fc47de7d83abc84076ecc05333c4f14f67b696ef652d2ee0ad5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-307-bf6f078e/soll-pr-307-linux-x64"
      sha256 "5821234849f9fcd940e9ab82f84e99643334d73f22c214aed714b9168eed87a8"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-307"
  end

  def caveats
    <<~EOS
      Experimental build from PR #307.
      Do not use in production. The binary is installed as
      `soll-pr-307` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-307", "--help"
  end
end
