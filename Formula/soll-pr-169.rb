class SollPr169 < Formula
  desc "Soll preview build (PR #169)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.169.05801d8b"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-169-05801d8b/soll-pr-169-macos-arm64"
    sha256 "5f73553c309f4eeceb346bf475d6eef4754bfb2bf4f08f253b64713c5d8f39d2"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-169-05801d8b/soll-pr-169-linux-arm64"
      sha256 "bb64c334ab4d77609687398597c2637c85569a6d6963b3e2d8d9be7f85a78137"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-169-05801d8b/soll-pr-169-linux-x64"
      sha256 "f7d8693f8445536d44507601d6abce0dd0d0dd09fb299c7bded4b519add482e1"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-169"
  end

  def caveats
    <<~EOS
      Experimental build from PR #169.
      Do not use in production. The binary is installed as
      `soll-pr-169` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-169", "--help"
  end
end
