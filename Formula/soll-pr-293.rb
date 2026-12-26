class SollPr293 < Formula
  desc "Soll preview build (PR #293)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.293.f3667daa"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-293-f3667daa/soll-pr-293-macos-arm64"
    sha256 "bb807dee972d0e70cb27b652d11f626fce41f70a235db5f16fc828fb77ba1fd0"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-293-f3667daa/soll-pr-293-linux-arm64"
      sha256 "fb1ff8641c50838109d1849bfa0a1f5422ecf8773ff3f14792cf8d41f48ed2c7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-293-f3667daa/soll-pr-293-linux-x64"
      sha256 "d922c3085cfe9ac3b9b22ddb71878b02421f941291f96a929ab2267b7d5db268"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-293"
  end

  def caveats
    <<~EOS
      Experimental build from PR #293.
      Do not use in production. The binary is installed as
      `soll-pr-293` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-293", "--help"
  end
end
