class SollPr264 < Formula
  desc "Soll preview build (PR #264)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.264.aaeb998c"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-264-aaeb998c/soll-pr-264-macos-arm64"
    sha256 "47bab1afaee577bc0a022ffd70f267fb1bdcbd50814a2442c4ba8ef67fc259d9"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-264-aaeb998c/soll-pr-264-linux-arm64"
      sha256 "5ee7920c7f56373b2ce59dfeb4e90655616520a72dc3251681f0921d4564282a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-264-aaeb998c/soll-pr-264-linux-x64"
      sha256 "4283e3ae92f4617f3c62cc601f3006e6f825311fef8f64ce5784cd7ba967cbc0"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-264"
  end

  def caveats
    <<~EOS
      Experimental build from PR #264.
      Do not use in production. The binary is installed as
      `soll-pr-264` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-264", "--help"
  end
end
