class SollPr155 < Formula
  desc "Soll preview build (PR #155)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.155.e44070eb"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-155-e44070eb/soll-pr-155-macos-arm64"
    sha256 "8bb794f86df0e8d09e6f6037b67163d2591689224a9b8654bc0269cb864f5dfe"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-155-e44070eb/soll-pr-155-linux-arm64"
      sha256 "e8f93c41226bcb5369e82c2cce06284350505b304e577b2fa106223a242e6507"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-155-e44070eb/soll-pr-155-linux-x64"
      sha256 "02a895d16fbba0b4e9acaebfe1f75ab461a0c19b4ce3d06caa947d043072b97d"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-155"
  end

  def caveats
    <<~EOS
      Experimental build from PR #155.
      Do not use in production. The binary is installed as
      `soll-pr-155` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-155", "--help"
  end
end
