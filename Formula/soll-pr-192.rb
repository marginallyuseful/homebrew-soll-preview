class SollPr192 < Formula
  desc "Soll preview build (PR #192)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.192.9ffb9833"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-192-9ffb9833/soll-pr-192-macos-arm64"
    sha256 "ddab8d84a2780d3de5c66603d96990f56e54716f947d55e76b5a5778fda9fe5e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-192-9ffb9833/soll-pr-192-linux-arm64"
      sha256 "4b340ef6e958247378158d613665f8623c81fae864a4768e2c3c69b48d0f95f5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-192-9ffb9833/soll-pr-192-linux-x64"
      sha256 "48b45c9cffb9aaebb00e7e7934cf2ebdd0b5c1f2f6c51a099947c2854de70ab9"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-192"
  end

  def caveats
    <<~EOS
      Experimental build from PR #192.
      Do not use in production. The binary is installed as
      `soll-pr-192` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-192", "--help"
  end
end
