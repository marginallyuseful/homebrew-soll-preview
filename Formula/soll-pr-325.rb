class SollPr325 < Formula
  desc "Soll preview build (PR #325)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.325.d99e2fff"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-d99e2fff/soll-pr-325-macos-arm64"
    sha256 "a26373371640db330e2a08471a82a31626fe2108f9c980d3d9974ac0888ad7a1"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-d99e2fff/soll-pr-325-linux-arm64"
      sha256 "0c90c2f70178747b7772fac8bf04efdd5a505bdc4b6864bda33cd867a7cc13dc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-d99e2fff/soll-pr-325-linux-x64"
      sha256 "45c785de207ffdd004178fae43676f270fba70c7913980ec3b337b2cdbb1f550"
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
