class SollPr228 < Formula
  desc "Soll preview build (PR #228)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.228.539a9dad"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-228-539a9dad/soll-pr-228-macos-arm64"
    sha256 "2c60c6dcbbb6d5cc71255e45fdeafb914cb91dd0c212ee17f29e276747356a8e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-228-539a9dad/soll-pr-228-linux-arm64"
      sha256 "9f7583c448e0e85fc4df9813c6cedea5d9608f8d44abbf31f01f8b234fba1d8e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-228-539a9dad/soll-pr-228-linux-x64"
      sha256 "d5d35cf786499b596fcdd51d2e3c482234e5b6aee893da97e279cd4d2d27c93e"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-228"
  end

  def caveats
    <<~EOS
      Experimental build from PR #228.
      Do not use in production. The binary is installed as
      `soll-pr-228` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-228", "--help"
  end
end
