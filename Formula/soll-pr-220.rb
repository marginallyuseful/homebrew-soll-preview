class SollPr220 < Formula
  desc "Soll preview build (PR #220)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.220.4efe551f"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-220-4efe551f/soll-pr-220-macos-arm64"
    sha256 "ca9f6e87e55b33d0e5e2d2092dff9c7c8dc811a273ac322d484c34183450a02b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-220-4efe551f/soll-pr-220-linux-arm64"
      sha256 "acc2d8f6b15f079d4f515bb665ef111888ff0f1d101bed7de90bd75b929a61bd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-220-4efe551f/soll-pr-220-linux-x64"
      sha256 "f504fb1016986eaad90b17abf8c903e5e2f82639dc13a50cae3ea04dec5f446f"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-220"
  end

  def caveats
    <<~EOS
      Experimental build from PR #220.
      Do not use in production. The binary is installed as
      `soll-pr-220` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-220", "--help"
  end
end
