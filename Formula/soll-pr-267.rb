class SollPr267 < Formula
  desc "Soll preview build (PR #267)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.267.1dc43f0c"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-267-1dc43f0c/soll-pr-267-macos-arm64"
    sha256 "c70a41edd1ed9a53068bca16647834cc5860bd406562a441b2b90714a03dc6e2"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-267-1dc43f0c/soll-pr-267-linux-arm64"
      sha256 "23e52ef931eeff8d401f6c639a610f2a75604a73d7ba5a1e5f4419e36e93f614"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-267-1dc43f0c/soll-pr-267-linux-x64"
      sha256 "711bc81866e5095650fc4874af84053a159374982273e5fb8ce553083bb1bdd5"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-267"
  end

  def caveats
    <<~EOS
      Experimental build from PR #267.
      Do not use in production. The binary is installed as
      `soll-pr-267` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-267", "--help"
  end
end
