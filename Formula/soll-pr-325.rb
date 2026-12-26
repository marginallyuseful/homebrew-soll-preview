class SollPr325 < Formula
  desc "Soll preview build (PR #325)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.325.c84a89d6"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-c84a89d6/soll-pr-325-macos-arm64"
    sha256 "89b2e31e90625190538fd7a1c1abc257ef56975b9dd690deb55287bd30974e30"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-c84a89d6/soll-pr-325-linux-arm64"
      sha256 "f4729a657381cde00772a178ee189aadc62c2f3e68b1cc8271dc02a78580f786"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-c84a89d6/soll-pr-325-linux-x64"
      sha256 "e37da4b4799ce75f66918ef250d5795ac0d3499adff310761a2cddf628bf6ca6"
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
