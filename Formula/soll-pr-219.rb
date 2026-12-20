class SollPr219 < Formula
  desc "Soll preview build (PR #219)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.219.d0fd9e4e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-219-d0fd9e4e/soll-pr-219-macos-arm64"
    sha256 "5dd2cd44cc4352a63cda10591a0b173afa3bfb102844f9971762805840611a4c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-219-d0fd9e4e/soll-pr-219-linux-arm64"
      sha256 "846bb1cc1df79b3e28862c9cbf1abc58aaa5a925dd0e03541ba327e73a31a785"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-219-d0fd9e4e/soll-pr-219-linux-x64"
      sha256 "07549eb6847a55ceecfd61b11c0ceb5d04f759b7b2cd42e838f771c5859f422c"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-219"
  end

  def caveats
    <<~EOS
      Experimental build from PR #219.
      Do not use in production. The binary is installed as
      `soll-pr-219` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-219", "--help"
  end
end
