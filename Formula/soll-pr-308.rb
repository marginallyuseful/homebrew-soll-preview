class SollPr308 < Formula
  desc "Soll preview build (PR #308)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.308.e4dcf27c"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-308-e4dcf27c/soll-pr-308-macos-arm64"
    sha256 "d890347432bf8128e5a346959618fe9b4d8aaa840606e312de35d5fc7bba9fcf"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-308-e4dcf27c/soll-pr-308-linux-arm64"
      sha256 "b1fb869798e9d8b60b20bdac67c9b652e6d441e2aacce8d8decbaffc30188242"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-308-e4dcf27c/soll-pr-308-linux-x64"
      sha256 "a17d0edbc1c406bd42f5a54b787b62b6e8148f18eb103ca839a05e9ee1d991c5"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-308"
  end

  def caveats
    <<~EOS
      Experimental build from PR #308.
      Do not use in production. The binary is installed as
      `soll-pr-308` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-308", "--help"
  end
end
