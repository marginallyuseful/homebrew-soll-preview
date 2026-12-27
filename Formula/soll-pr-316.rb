class SollPr316 < Formula
  desc "Soll preview build (PR #316)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.316.e7f34c0d"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-e7f34c0d/soll-pr-316-macos-arm64"
    sha256 "736485d78402d227e2c7c6f0ba849840a70b1832a2a43b0d4ec6c98cebc52516"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-e7f34c0d/soll-pr-316-linux-arm64"
      sha256 "226fb817fb004dce9fa713f4c719f6410a16613a1ec5958495dd331e49a4571f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-e7f34c0d/soll-pr-316-linux-x64"
      sha256 "70191cf581fe93e3904688e60196ea758e9fe41c2234af18d0715f80711e11b4"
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
