class SollPr316 < Formula
  desc "Soll preview build (PR #316)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.316.f199542b"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-f199542b/soll-pr-316-macos-arm64"
    sha256 "887d24ef2372a5bf151abf2d7afa89cd438e73824bff4d1770c32753d067ee9c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-f199542b/soll-pr-316-linux-arm64"
      sha256 "b342b1b0cd5a34d564e18efc960e46f01ab3ba595174954c9da8518a00c03b0e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-f199542b/soll-pr-316-linux-x64"
      sha256 "cb054bec8d3e08ef908c4e4e945db3cea339ae030d495a082cf93cb79356d31c"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-316"
  end

  def caveats
    <<~EOS
      Experimental build from PR #316.
      Do not use in production. The binary is installed as
      `soll-pr-316` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-316", "--help"
  end
end
