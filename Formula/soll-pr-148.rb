class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.8c5fb33c"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-8c5fb33c/soll-pr-148-macos-arm64"
    sha256 "85f7d5cb432f855fc1c049dd02293ed55a7de04d80e97d07d8a536a564f95df2"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-8c5fb33c/soll-pr-148-linux-arm64"
      sha256 "7f850fd4510615fa5ed566a242ea19910692472d0d573233f69e7fb685b8d516"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-8c5fb33c/soll-pr-148-linux-x64"
      sha256 "c679fe33510e033fb62b52bf8f1de97013715328598e8e1974b21a22d737091f"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-148"
  end

  def caveats
    <<~EOS
      Experimental build from PR #148.
      Do not use in production. The binary is installed as
      `soll-pr-148` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-148", "--help"
  end
end
