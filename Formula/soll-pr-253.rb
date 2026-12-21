class SollPr253 < Formula
  desc "Soll preview build (PR #253)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.253.96a1056f"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-253-96a1056f/soll-pr-253-macos-arm64"
    sha256 "f0323dd3f0af4c998bf4ac8c551d5f8c039a019e2fdf80db60656a62f44d7dc7"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-253-96a1056f/soll-pr-253-linux-arm64"
      sha256 "ac10f1ddca1ac0cc2fb5d5a4b7c276f29f7c5286d185661165c00cfd4a02427f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-253-96a1056f/soll-pr-253-linux-x64"
      sha256 "005a407371019a874422236afd8c043ac812b81006d8cf2e5bb1c8ccea4e1562"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-253"
  end

  def caveats
    <<~EOS
      Experimental build from PR #253.
      Do not use in production. The binary is installed as
      `soll-pr-253` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-253", "--help"
  end
end
