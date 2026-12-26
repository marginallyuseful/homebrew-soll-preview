class SollPr285 < Formula
  desc "Soll preview build (PR #285)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.285.7bd50ba6"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-285-7bd50ba6/soll-pr-285-macos-arm64"
    sha256 "43a1175539594287a0a4d726cead6e8a629dc06a451d8bda4cc5402eeb6a8ad5"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-285-7bd50ba6/soll-pr-285-linux-arm64"
      sha256 "6fba5fc331420e6ff40cf3971d13cd8647a55993a5686a46e801190ad0a142b7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-285-7bd50ba6/soll-pr-285-linux-x64"
      sha256 "2f63cbcdf1d7a97f9959b5e2d3ff71963b40f87bd2c9ca862a47d424ee6ea983"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-285"
  end

  def caveats
    <<~EOS
      Experimental build from PR #285.
      Do not use in production. The binary is installed as
      `soll-pr-285` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-285", "--help"
  end
end
