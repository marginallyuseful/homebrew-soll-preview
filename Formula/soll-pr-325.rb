class SollPr325 < Formula
  desc "Soll preview build (PR #325)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.325.b7a713a4"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-b7a713a4/soll-pr-325-macos-arm64"
    sha256 "84dbb67dfb802e40f287051d24c8b5acb2062cc0b6f2d24d2f48f03d27c8ec8a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-b7a713a4/soll-pr-325-linux-arm64"
      sha256 "1827909d1b04668755ae2dfae20eea5df6de77c2fab4845e546dc28759962461"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-b7a713a4/soll-pr-325-linux-x64"
      sha256 "232427c9ff0e0f88e063ff69aabfa22f7df70118bcae088eea135ea61e9cb255"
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
