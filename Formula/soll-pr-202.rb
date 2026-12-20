class SollPr202 < Formula
  desc "Soll preview build (PR #202)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.202.837542e9"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-202-837542e9/soll-pr-202-macos-arm64"
    sha256 "320994ad3248884c3e190d83b5e5fb791e56956d2b86bb6969eec1d1a9932a0a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-202-837542e9/soll-pr-202-linux-arm64"
      sha256 "c18dd32ed3c28509249907d961c80c5ccd075c4717812320ebf93587930eca45"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-202-837542e9/soll-pr-202-linux-x64"
      sha256 "250376cb634b2cf024ea1b52bb2acd6ca4d1f126004973fb1e26a215ee562eaf"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-202"
  end

  def caveats
    <<~EOS
      Experimental build from PR #202.
      Do not use in production. The binary is installed as
      `soll-pr-202` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-202", "--help"
  end
end
