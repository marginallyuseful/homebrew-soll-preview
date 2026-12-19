class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.680a0085"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-680a0085/soll-pr-148-macos-arm64"
    sha256 "e0f923e15612c8d6ca4c4fd46845db2a9b9340473684a2193ea6727b02369ed5"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-680a0085/soll-pr-148-linux-arm64"
      sha256 "3aedac55adc862f74460a6de6daff250c1021f4959e2c3ffcff57b066d9fb326"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-680a0085/soll-pr-148-linux-x64"
      sha256 "2c930f6a2f76ba69e328ce999528d5443b9901af736573b253cd3a4ae75e8d51"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-148"
  end

  def caveats
    <<~EOS
      Experimental build from PR #148.
      Do not use in production. The binary is installed as
      `soll-pr-148` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-148", "--help"
  end
end
