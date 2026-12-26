class SollPr325 < Formula
  desc "Soll preview build (PR #325)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.325.1653fc87"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-1653fc87/soll-pr-325-macos-arm64"
    sha256 "5936fefcc9b663f0d018bd330d765e0b16e32858f1c768d89dc7a82135669e6c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-1653fc87/soll-pr-325-linux-arm64"
      sha256 "80e8ba087f002c619d550531d5a0b8cc46b4ea9218e21a7bb3e83a0c338db773"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-1653fc87/soll-pr-325-linux-x64"
      sha256 "bfbc9d96a696c5001c41c26a744251fff15523ae789b63ad12cfe565c08c9e3d"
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
