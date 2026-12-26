class SollPr289 < Formula
  desc "Soll preview build (PR #289)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.289.40bfd031"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-289-40bfd031/soll-pr-289-macos-arm64"
    sha256 "878daa637f1275bc52dfe0c55975d871a725cbb293dc1ff3e36cdcd383fb217b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-289-40bfd031/soll-pr-289-linux-arm64"
      sha256 "634e3572b2fb4dd473b394580f9983e44390b7ac4949b7a8e1b6545f5d2c403b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-289-40bfd031/soll-pr-289-linux-x64"
      sha256 "a0f304d1e7523a5e5d14ea35ee34a4af64197dcf0af450aff2ea3f7743ec81a2"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-289"
  end

  def caveats
    <<~EOS
      Experimental build from PR #289.
      Do not use in production. The binary is installed as
      `soll-pr-289` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-289", "--help"
  end
end
