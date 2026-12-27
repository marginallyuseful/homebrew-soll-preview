class SollPr263 < Formula
  desc "Soll preview build (PR #263)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.263.be14c1a7"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-be14c1a7/soll-pr-263-macos-arm64"
    sha256 "0ccc89112be2236d160131bb745061eab6188f62c8620bf3f9b50cf6675843f7"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-be14c1a7/soll-pr-263-linux-arm64"
      sha256 "e30a5e8a2bdcb0ab91ebf24db5fdd99046a80bff68df15b0bd7bba654e13ed04"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-be14c1a7/soll-pr-263-linux-x64"
      sha256 "efbba15c24f1bff787a72d93d02b8d336de0e8b3e65f2f48069ddb79ed3d578b"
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
