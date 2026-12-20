class SollPr216 < Formula
  desc "Soll preview build (PR #216)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.216.34695a4f"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-216-34695a4f/soll-pr-216-macos-arm64"
    sha256 "370c3292cfb79ed3f59900dd0881277471868668a71235fd8feda7880abfac1b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-216-34695a4f/soll-pr-216-linux-arm64"
      sha256 "a3d488b264c9f1cccf176a06f4fd00ba01ce8983a49e496f434fb0bf7aa3d170"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-216-34695a4f/soll-pr-216-linux-x64"
      sha256 "1bf0b5c6fecc1abdf617601c24c14f9737fb94298e1c76196c724e8dc96fe4f9"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-216"
  end

  def caveats
    <<~EOS
      Experimental build from PR #216.
      Do not use in production. The binary is installed as
      `soll-pr-216` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-216", "--help"
  end
end
