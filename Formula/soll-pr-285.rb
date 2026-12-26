class SollPr285 < Formula
  desc "Soll preview build (PR #285)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.285.1b075bc0"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-285-1b075bc0/soll-pr-285-macos-arm64"
    sha256 "59bc94ab2639cdc65e0dff89f2729744059f32c342021de4059794c4d48fc3f9"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-285-1b075bc0/soll-pr-285-linux-arm64"
      sha256 "41c6e86bc66b71c65b866fb3827345d05fba316aa7e1987fc203220f17a1115c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-285-1b075bc0/soll-pr-285-linux-x64"
      sha256 "966c7200ab52f36c4cf003c1f508da044959671a5d0d885c926aa4deaa9821d9"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-285"
  end

  def caveats
    <<~EOS
      Experimental build from PR #285.
      Do not use in production. The binary is installed as
      `soll-pr-285` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-285", "--help"
  end
end
