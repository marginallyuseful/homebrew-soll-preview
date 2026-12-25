class SollPr263 < Formula
  desc "Soll preview build (PR #263)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.263.b22f7fc7"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-b22f7fc7/soll-pr-263-macos-arm64"
    sha256 "da333163ad2c796411934abe717a4690dcaa0b6684c8ab7220b13693aa82655a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-b22f7fc7/soll-pr-263-linux-arm64"
      sha256 "6365989fee5f47f6e32c50d69cafe0473a956a99699ef0f99d054f8024769472"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-b22f7fc7/soll-pr-263-linux-x64"
      sha256 "19c96d7929b584f18b5137c1749f98e6e61d5576cd621da3f8c0ea7e65db4dfa"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-263"
  end

  def caveats
    <<~EOS
      Experimental build from PR #263.
      Do not use in production. The binary is installed as
      `soll-pr-263` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-263", "--help"
  end
end
