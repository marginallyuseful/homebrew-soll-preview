class SollPr282 < Formula
  desc "Soll preview build (PR #282)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.282.5a396473"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-282-5a396473/soll-pr-282-macos-arm64"
    sha256 "e932726fd4c9557fb0b4cb7504f22324f22c23c82b58440a2e9be4ffc6c67982"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-282-5a396473/soll-pr-282-linux-arm64"
      sha256 "507e595025338250300d96798ea601b436af22ecebe5cd47ca1b2831dae64b60"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-282-5a396473/soll-pr-282-linux-x64"
      sha256 "aef7a5a29b56ba00842cba4301df6cd7a753fbd804f66180e6a0d1de288c6e1d"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-282"
  end

  def caveats
    <<~EOS
      Experimental build from PR #282.
      Do not use in production. The binary is installed as
      `soll-pr-282` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-282", "--help"
  end
end
