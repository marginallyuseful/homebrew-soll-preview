class SollPr325 < Formula
  desc "Soll preview build (PR #325)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.325.06da3095"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-06da3095/soll-pr-325-macos-arm64"
    sha256 "eaffa00db92bd8760229b357a199c4b10c56502641c1900bc747e65a82b03860"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-06da3095/soll-pr-325-linux-arm64"
      sha256 "69a6899f2a691d3658e18fd69eeb2aa46dc24235c1b9861598db48064d992343"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-06da3095/soll-pr-325-linux-x64"
      sha256 "3afa56dba6a09c890acd7944b7a83709e5e6047b719d10818238eb79da844be6"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-325"
  end

  def caveats
    <<~EOS
      Experimental build from PR #325.
      Do not use in production. The binary is installed as
      `soll-pr-325` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-325", "--help"
  end
end
