class SollPr311 < Formula
  desc "Soll preview build (PR #311)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.311.b6d0bc0e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-311-b6d0bc0e/soll-pr-311-macos-arm64"
    sha256 "5b8ddecd92a55cdc9f35c76cbb5566d35eddd43a39c3590bf089daf46b2077db"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-311-b6d0bc0e/soll-pr-311-linux-arm64"
      sha256 "cce26adb0ce2f7f9613827a6d70649780c2fdc80c52b80b6a234d968ce4a7174"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-311-b6d0bc0e/soll-pr-311-linux-x64"
      sha256 "88bcb854382db13c286683fcf5d96ff35117991e7f94b746bd15a5e2ac37a4bb"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-311"
  end

  def caveats
    <<~EOS
      Experimental build from PR #311.
      Do not use in production. The binary is installed as
      `soll-pr-311` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-311", "--help"
  end
end
