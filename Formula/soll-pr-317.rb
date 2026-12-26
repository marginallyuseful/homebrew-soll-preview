class SollPr317 < Formula
  desc "Soll preview build (PR #317)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.317.85a5aed3"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-317-85a5aed3/soll-pr-317-macos-arm64"
    sha256 "0f85da957408a096e8560488ca79073c4a6be3f40580df2fcb0c4f6cc947f2b4"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-317-85a5aed3/soll-pr-317-linux-arm64"
      sha256 "250c6a8b61c204e6e73d491d385c79bb3c4b391fb72781f23d479c26953ebf84"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-317-85a5aed3/soll-pr-317-linux-x64"
      sha256 "ba6a74a55b6cd0ccf7a7dd18be2084aef4c595dc31901191a90c7847878bd177"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-317"
  end

  def caveats
    <<~EOS
      Experimental build from PR #317.
      Do not use in production. The binary is installed as
      `soll-pr-317` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-317", "--help"
  end
end
