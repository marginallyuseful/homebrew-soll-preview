class SollPr275 < Formula
  desc "Soll preview build (PR #275)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.275.519d316b"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-275-519d316b/soll-pr-275-macos-arm64"
    sha256 "8924b5220d055077512bdd7997ecc8c75874a6f3b0ed9ea0c97926dcee8ec54a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-275-519d316b/soll-pr-275-linux-arm64"
      sha256 "d86d71d98f35cb2011b8a18473d8148e126941863a10265bab5f44e440e166f9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-275-519d316b/soll-pr-275-linux-x64"
      sha256 "95406fb9b7625120e00973a0c1d6c52bc51516d6d84e75f80b65b5cee96eb61c"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-275"
  end

  def caveats
    <<~EOS
      Experimental build from PR #275.
      Do not use in production. The binary is installed as
      `soll-pr-275` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-275", "--help"
  end
end
