class SollPr325 < Formula
  desc "Soll preview build (PR #325)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.325.eae9cb3d"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-eae9cb3d/soll-pr-325-macos-arm64"
    sha256 "f06a7db08c825394c7d0b9b89c9d8fe366aa99bab93e3bd524a0d8fdf67224d6"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-eae9cb3d/soll-pr-325-linux-arm64"
      sha256 "04d34d6ec1ba5564c3922bf71ea279e1b957709569fb06e2c8dae2ef9ba57aec"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-eae9cb3d/soll-pr-325-linux-x64"
      sha256 "6a3f613168f181893722ca9ef466168f687cc01f7cc44cfea93b0865ede59bc6"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-325"
  end

  def caveats
    <<~EOS
      Experimental build from PR #325.
      Do not use in production. The binary is installed as
      `soll-pr-325` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-325", "--help"
  end
end
