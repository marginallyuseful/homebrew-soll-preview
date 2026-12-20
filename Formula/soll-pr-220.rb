class SollPr220 < Formula
  desc "Soll preview build (PR #220)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.220.8afd6c13"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-220-8afd6c13/soll-pr-220-macos-arm64"
    sha256 "4a412b6322adcabab9ff8ee74d5ba1441ab66bfb3d9383b32fa4fe807a61b166"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-220-8afd6c13/soll-pr-220-linux-arm64"
      sha256 "1afecad9be11b4055360485203c2a1dd766c2c48e8b8c317f26afdef6efa4c52"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-220-8afd6c13/soll-pr-220-linux-x64"
      sha256 "b8d16fae909977eace406a25d1f866a764be2a0070a2e9146874e7bff9e0af72"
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
