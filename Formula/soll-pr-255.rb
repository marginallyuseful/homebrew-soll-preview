class SollPr255 < Formula
  desc "Soll preview build (PR #255)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.255.1e0890c1"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-1e0890c1/soll-pr-255-macos-arm64"
    sha256 "ccff9d173a0f1b84b94c50c54f2a73c888b8b9112a6e3db8b8fc290b07f0e50f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-1e0890c1/soll-pr-255-linux-arm64"
      sha256 "9ed2b8886aa2202561330b7b65df3514471797754b5d50cc94fe1a175492fcbd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-1e0890c1/soll-pr-255-linux-x64"
      sha256 "614180ba3bbdec80eeb67d4d703762d686b439c2104767fdb15e0cf4bf450460"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-255"
  end

  def caveats
    <<~EOS
      Experimental build from PR #255.
      Do not use in production. The binary is installed as
      `soll-pr-255` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-255", "--help"
  end
end
