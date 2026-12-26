class SollPr301 < Formula
  desc "Soll preview build (PR #301)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.301.49b46b6b"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-301-49b46b6b/soll-pr-301-macos-arm64"
    sha256 "8a2367f7d1c8186a95eb5ef9b029d9a9eb42a5674af51c04888a4763e401cc3c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-301-49b46b6b/soll-pr-301-linux-arm64"
      sha256 "f5c56f00038a2b37e225f27121cf36425b2adf719c3618b8c5a71e93e28fbfde"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-301-49b46b6b/soll-pr-301-linux-x64"
      sha256 "803d8322a2c494acc6916951bbdd73519e96b01124077990af3658e4b9ee0c47"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-301"
  end

  def caveats
    <<~EOS
      Experimental build from PR #301.
      Do not use in production. The binary is installed as
      `soll-pr-301` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-301", "--help"
  end
end
