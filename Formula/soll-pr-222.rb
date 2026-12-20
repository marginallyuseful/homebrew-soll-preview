class SollPr222 < Formula
  desc "Soll preview build (PR #222)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.222.667e979f"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-222-667e979f/soll-pr-222-macos-arm64"
    sha256 "609c39fb49de34282542c14037e92b0f4ecd109eb0b6fb2cfa00ccb97b7430d8"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-222-667e979f/soll-pr-222-linux-arm64"
      sha256 "4cb8409cb7d709a6b8028afb72940b1321cebbd1e78b276a02fa11a19fae83e1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-222-667e979f/soll-pr-222-linux-x64"
      sha256 "abcf3006b017f2385202dadf156e7d8d48775116b79a8100ea9f2b66c3a3bdcb"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-222"
  end

  def caveats
    <<~EOS
      Experimental build from PR #222.
      Do not use in production. The binary is installed as
      `soll-pr-222` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-222", "--help"
  end
end
