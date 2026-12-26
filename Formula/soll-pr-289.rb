class SollPr289 < Formula
  desc "Soll preview build (PR #289)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.289.2a06888e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-289-2a06888e/soll-pr-289-macos-arm64"
    sha256 "b5a15f9aa2153becf62ca2862c7007aa059f9142d02ae3f77462699d7ea6726a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-289-2a06888e/soll-pr-289-linux-arm64"
      sha256 "d2e7cc3ca3ffda1a995b452d09f272011b6b38cd4e690857f83fc193f28c658d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-289-2a06888e/soll-pr-289-linux-x64"
      sha256 "432d1a079ce54a773b7e1b61b46cc9f34d34d037885b2cbaf5e1ef8baedf8a58"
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
