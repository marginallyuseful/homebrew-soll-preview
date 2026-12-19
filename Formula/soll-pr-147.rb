class SollPr147 < Formula
  desc "Soll preview build (PR #147)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.147.ff4695d0"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-ff4695d0/soll-pr-147-macos-arm64"
    sha256 "512348844798fd7b03f2be992f7cd2e182ece70082fe11b8cad718b1a2932c94"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-ff4695d0/soll-pr-147-linux-arm64"
      sha256 "5ed7bd971dce992685fdaa3b43a330998a7a2a942080438e1b1802ca788b33c7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-ff4695d0/soll-pr-147-linux-x64"
      sha256 "566cd79a6c08e2e1f55f4cfeabb3fa08c2ffd8239507658a7c24cd46c6f47ca9"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-147"
  end

  def caveats
    <<~EOS
      Experimental build from PR #147.
      Do not use in production. The binary is installed as
      `soll-pr-147` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-147", "--help"
  end
end
