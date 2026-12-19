class SollPr168 < Formula
  desc "Soll preview build (PR #168)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.168.343426bc"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-168-343426bc/soll-pr-168-macos-arm64"
    sha256 "c07056a5f5dff4cd1f4a3218fea1f79bc2ee1c074f7107f2d1d36859f110ee09"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-168-343426bc/soll-pr-168-linux-arm64"
      sha256 "4b1cd95552f99ae0f5991152e84d7d5405902564877b234472208a4da1fa9c59"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-168-343426bc/soll-pr-168-linux-x64"
      sha256 "288df72addd575bf3740e21e53fd231d992bc1e513f2d265137fb440d27562dd"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-168"
  end

  def caveats
    <<~EOS
      Experimental build from PR #168.
      Do not use in production. The binary is installed as
      `soll-pr-168` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-168", "--help"
  end
end
