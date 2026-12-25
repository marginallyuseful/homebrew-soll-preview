class SollPr261 < Formula
  desc "Soll preview build (PR #261)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.261.fa029853"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-261-fa029853/soll-pr-261-macos-arm64"
    sha256 "a64206f29f137bbf6d77dd67e284ff96448f6fe911745fc4e49d8f1750fba89a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-261-fa029853/soll-pr-261-linux-arm64"
      sha256 "7b03c4d5d32c90b91546a34eadb174bfea09fed77506987f44b3241b608d2349"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-261-fa029853/soll-pr-261-linux-x64"
      sha256 "84800a39a3d4f2ce743bb7eb1f2ca1a4f2ef4d5bad6377cc67bb0f3d81dcea12"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-261"
  end

  def caveats
    <<~EOS
      Experimental build from PR #261.
      Do not use in production. The binary is installed as
      `soll-pr-261` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-261", "--help"
  end
end
