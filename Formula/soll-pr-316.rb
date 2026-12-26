class SollPr316 < Formula
  desc "Soll preview build (PR #316)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.316.e27acc24"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-e27acc24/soll-pr-316-macos-arm64"
    sha256 "b02c22daece4819d799cb1a4d8eec1fa11078a2f16b6385d8c7f1f7c5172467a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-e27acc24/soll-pr-316-linux-arm64"
      sha256 "7acc6194ce1c70fbdd6a82cf135b91b13197f09f839121594f2ab219a1ce055e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-e27acc24/soll-pr-316-linux-x64"
      sha256 "fed67cf6f1b6923bbe2e65684cb1bf2bb1f82b631d896777a77e0e4c4a96f002"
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
