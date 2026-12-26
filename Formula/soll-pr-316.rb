class SollPr316 < Formula
  desc "Soll preview build (PR #316)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.316.8731db1a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-8731db1a/soll-pr-316-macos-arm64"
    sha256 "f302bc85686dc9bc8f141c3d7d2e2b6de930c9beac2adcf903a4dbf20b0ce530"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-8731db1a/soll-pr-316-linux-arm64"
      sha256 "8c217fd37090c1c464b945924c913d7dd1f02cfde05e6013a01c9e830fe62c3f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-8731db1a/soll-pr-316-linux-x64"
      sha256 "610fb5e85589fbc85a53e6cc25ae11c97031acde4026a5dfa3f420959e2b5a34"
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
