class SollPr318 < Formula
  desc "Soll preview build (PR #318)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.318.bf38dd9e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-318-bf38dd9e/soll-pr-318-macos-arm64"
    sha256 "be685c6dc06042d479211702ede47853e7a89cdbb753ba5005bce6b7fb620a81"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-318-bf38dd9e/soll-pr-318-linux-arm64"
      sha256 "d867b9cd89738f14d6be1ea77fb19adfbefadfdfc5acfc5ad3e2760dac736630"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-318-bf38dd9e/soll-pr-318-linux-x64"
      sha256 "758273c76574e7f9a1761a1e1e89026f4f4523e2101a5a15e1b61429f97f7ec9"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-318"
  end

  def caveats
    <<~EOS
      Experimental build from PR #318.
      Do not use in production. The binary is installed as
      `soll-pr-318` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-318", "--help"
  end
end
