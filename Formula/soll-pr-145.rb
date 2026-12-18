class SollPr145 < Formula
  desc "Soll preview build (PR #145)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.145.cf8ac6ad"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-145-cf8ac6ad/soll-pr-145-macos-arm64"
    sha256 "da606fc429d373bbe7130458adca79bfaf9562c416631f7f35416bb295844056"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-145-cf8ac6ad/soll-pr-145-linux-arm64"
      sha256 "803bacedc3334ded84c09c954cdaba6f44f4da186d6bfef49883fcaca68acad5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-145-cf8ac6ad/soll-pr-145-linux-x64"
      sha256 "e3c965c94975ecad23d25113eb9b0a32ab1c2375c8b0a4899b38b6da285205d4"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-145"
  end

  def caveats
    <<~EOS
      Experimental build from PR #145.
      Do not use in production. The binary is installed as
      `soll-pr-145` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-145", "--help"
  end
end
