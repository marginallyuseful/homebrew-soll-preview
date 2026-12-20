class SollPr193 < Formula
  desc "Soll preview build (PR #193)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.193.6cd9bb7d"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-193-6cd9bb7d/soll-pr-193-macos-arm64"
    sha256 "cbc74771c345ddb926ef445fe61c5ea0e444f27c87ac07062dcb2aa2221ea922"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-193-6cd9bb7d/soll-pr-193-linux-arm64"
      sha256 "6a78785b795896c5f2a1ce00dadf8a0fb12aa77d2ca8fdeb45cb9adb707671a2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-193-6cd9bb7d/soll-pr-193-linux-x64"
      sha256 "aa524b4b6bf7b5ce02fefe753a472f05d8f436bfbb7b77f3415a7bb873dfc6f1"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-193"
  end

  def caveats
    <<~EOS
      Experimental build from PR #193.
      Do not use in production. The binary is installed as
      `soll-pr-193` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-193", "--help"
  end
end
