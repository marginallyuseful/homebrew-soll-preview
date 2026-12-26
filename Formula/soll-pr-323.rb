class SollPr323 < Formula
  desc "Soll preview build (PR #323)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.323.0f6d2420"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-323-0f6d2420/soll-pr-323-macos-arm64"
    sha256 "fe542bde2b8bf96f5e91bbff775c2c5731773108b0364eb94b8f51641c0e6314"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-323-0f6d2420/soll-pr-323-linux-arm64"
      sha256 "91e22872d656205ea089a0d8cba185d6b9d65989bc2cfa021ee6b65e0e5fd2ee"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-323-0f6d2420/soll-pr-323-linux-x64"
      sha256 "9f84ebf2474a8532823184420c792c87b43cee3d0b1722c537a83d70509f4d00"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-323"
  end

  def caveats
    <<~EOS
      Experimental build from PR #323.
      Do not use in production. The binary is installed as
      `soll-pr-323` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-323", "--help"
  end
end
