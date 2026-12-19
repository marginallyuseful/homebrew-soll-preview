class SollPr143 < Formula
  desc "Soll preview build (PR #143)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.143.dc596d8c"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-dc596d8c/soll-pr-143-macos-arm64"
    sha256 "5829d7ba8b7d0005aeb2fb3d9d20b25f3bf520839ab9e0ede23218efc5a68e52"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-dc596d8c/soll-pr-143-linux-arm64"
      sha256 "7d06328b3539a43000f8e10ada4c2327ea131b9950b54df19da2119ea1ef9583"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-dc596d8c/soll-pr-143-linux-x64"
      sha256 "cf20466bdef83da6c5387950d62489c7f29aeca74567666f13f9b5bd1accf318"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-143"
  end

  def caveats
    <<~EOS
      Experimental build from PR #143.
      Do not use in production. The binary is installed as
      `soll-pr-143` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-143", "--help"
  end
end
