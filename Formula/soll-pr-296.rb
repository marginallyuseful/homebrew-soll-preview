class SollPr296 < Formula
  desc "Soll preview build (PR #296)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.296.fcd2ae23"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-296-fcd2ae23/soll-pr-296-macos-arm64"
    sha256 "1b4365b24fac80db1e6df8c0447caf23dbb87f81a55bc8c32b2fad76540904ae"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-296-fcd2ae23/soll-pr-296-linux-arm64"
      sha256 "fcc305648b09cdf790c03df2cb78b6226c968cf78d4516a8bf2fa3e8abf46020"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-296-fcd2ae23/soll-pr-296-linux-x64"
      sha256 "924dc50f636f3d36f68ab718b466bde7f2b196fde3e32f8d8bee30b15eba5771"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-296"
  end

  def caveats
    <<~EOS
      Experimental build from PR #296.
      Do not use in production. The binary is installed as
      `soll-pr-296` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-296", "--help"
  end
end
