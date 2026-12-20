class SollPr170 < Formula
  desc "Soll preview build (PR #170)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.170.76bf1a40"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-76bf1a40/soll-pr-170-macos-arm64"
    sha256 "6e16c8c2b2f0f03bf3dd6ffbe315feed7c43066eade461301927715c05327d40"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-76bf1a40/soll-pr-170-linux-arm64"
      sha256 "655539ecc51a63ae7f4f1adb2002b6eab17665c43ac4128f4608e2b6e4881ca7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-76bf1a40/soll-pr-170-linux-x64"
      sha256 "6f3ebcb7f9f2108134858a7c6b77d5475f06db04c33ee173b441d3d8e0f1141f"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-170"
  end

  def caveats
    <<~EOS
      Experimental build from PR #170.
      Do not use in production. The binary is installed as
      `soll-pr-170` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-170", "--help"
  end
end
