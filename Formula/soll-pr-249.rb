class SollPr249 < Formula
  desc "Soll preview build (PR #249)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.249.613427b2"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-249-613427b2/soll-pr-249-macos-arm64"
    sha256 "cc9e211d9cd955b907a782ba2ebc74ed86e6f062bf31725fbbc1195c4c93193e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-249-613427b2/soll-pr-249-linux-arm64"
      sha256 "62eff8c02f0844b2706078e99ef3d244f33afe529cd3bd3225572681aba9a410"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-249-613427b2/soll-pr-249-linux-x64"
      sha256 "6cfc3c4321f9bee12a4c57b099d0577c5ac748ace13c5fe21f9a1e87031d8682"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-249"
  end

  def caveats
    <<~EOS
      Experimental build from PR #249.
      Do not use in production. The binary is installed as
      `soll-pr-249` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-249", "--help"
  end
end
