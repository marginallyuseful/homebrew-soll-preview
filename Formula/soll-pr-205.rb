class SollPr205 < Formula
  desc "Soll preview build (PR #205)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.205.ae9bd8b9"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-205-ae9bd8b9/soll-pr-205-macos-arm64"
    sha256 "c282655ba2608f2fab275a8c0b863176223015cd9281b3139a0b665dbc9fe47c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-205-ae9bd8b9/soll-pr-205-linux-arm64"
      sha256 "ac7ff640d2b4b3d13b1234c1d903a462a2c64a6750e2bd0cded2059554a226db"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-205-ae9bd8b9/soll-pr-205-linux-x64"
      sha256 "f4f2a697ad943a7fd3cc6e5200126240af66c5fa5815d5c9bfb278ebab14f92c"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-205"
  end

  def caveats
    <<~EOS
      Experimental build from PR #205.
      Do not use in production. The binary is installed as
      `soll-pr-205` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-205", "--help"
  end
end
