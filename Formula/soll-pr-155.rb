class SollPr155 < Formula
  desc "Soll preview build (PR #155)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.155.702b00bd"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-155-702b00bd/soll-pr-155-macos-arm64"
    sha256 "dece06f833d0a6da4cf916b8de9df276d6ca99c0c72e913aadb2aae829b4c953"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-155-702b00bd/soll-pr-155-linux-arm64"
      sha256 "15aedad72bfd15936974fe309ecf435c165b7f06ea5d4e9750dd66a8d6732588"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-155-702b00bd/soll-pr-155-linux-x64"
      sha256 "dbc40c8418d1da0dae5db70e181c987246516e449e9489fbe2ee360960ae32a8"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-155"
  end

  def caveats
    <<~EOS
      Experimental build from PR #155.
      Do not use in production. The binary is installed as
      `soll-pr-155` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-155", "--help"
  end
end
