class SollPr276 < Formula
  desc "Soll preview build (PR #276)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.276.a076b1b0"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-276-a076b1b0/soll-pr-276-macos-arm64"
    sha256 "9416096aa9eb79b5c0b613787a111552f0d36f449dd2675003f5c3614945599a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-276-a076b1b0/soll-pr-276-linux-arm64"
      sha256 "d9b2e72a4a15a0fe1e27fbcd3c679227d128dd640b1fb93f5132be7b362e2224"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-276-a076b1b0/soll-pr-276-linux-x64"
      sha256 "5f0c23db9190de33d9f8cce4eee01eb674f12fca08353af38582a7985df18383"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-276"
  end

  def caveats
    <<~EOS
      Experimental build from PR #276.
      Do not use in production. The binary is installed as
      `soll-pr-276` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-276", "--help"
  end
end
