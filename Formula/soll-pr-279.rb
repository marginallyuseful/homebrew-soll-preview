class SollPr279 < Formula
  desc "Soll preview build (PR #279)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.279.90fd3f95"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-279-90fd3f95/soll-pr-279-macos-arm64"
    sha256 "61cabe9fa3637444fa859b417d07a49ddb0cc1cd2528bd373632c420a5c37809"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-279-90fd3f95/soll-pr-279-linux-arm64"
      sha256 "c1ed0afce3329468c1584085bcce44adfcbdbf225bd51051ced4f4436e085ff6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-279-90fd3f95/soll-pr-279-linux-x64"
      sha256 "f8c3d2ded96b60d24f029e4a5f979bb24849389d172ae7d0447bdfac1bc769e0"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-279"
  end

  def caveats
    <<~EOS
      Experimental build from PR #279.
      Do not use in production. The binary is installed as
      `soll-pr-279` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-279", "--help"
  end
end
