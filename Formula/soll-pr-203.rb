class SollPr203 < Formula
  desc "Soll preview build (PR #203)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.203.b3a4f9cb"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-203-b3a4f9cb/soll-pr-203-macos-arm64"
    sha256 "3f65dbc094234329bd7cf344dfb89138c1bd9b9889b6dc64379790c892b8a4ce"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-203-b3a4f9cb/soll-pr-203-linux-arm64"
      sha256 "babdd704ef21f8eece618005550a62f7f2b08a96955dbc763dbaf845445f809b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-203-b3a4f9cb/soll-pr-203-linux-x64"
      sha256 "b05d946a754b87d6f9dd786e03fe72f63bb442ef16e7b8455e8b082890e77de0"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-203"
  end

  def caveats
    <<~EOS
      Experimental build from PR #203.
      Do not use in production. The binary is installed as
      `soll-pr-203` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-203", "--help"
  end
end
