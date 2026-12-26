class SollPr321 < Formula
  desc "Soll preview build (PR #321)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.321.06186f07"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-321-06186f07/soll-pr-321-macos-arm64"
    sha256 "bf4f627c5acdd98256c59e5c7ba6406aaed4e331829bc353e32c82048d9e295c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-321-06186f07/soll-pr-321-linux-arm64"
      sha256 "a7bfb5a6cda96c28aabb459368ef8a709cbb5c5f69d26356437ff58a6597952f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-321-06186f07/soll-pr-321-linux-x64"
      sha256 "4b5c6d36e3d3df6563253ddf5138da92358a063cd7346f77c3329b9fc8acc6b9"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-321"
  end

  def caveats
    <<~EOS
      Experimental build from PR #321.
      Do not use in production. The binary is installed as
      `soll-pr-321` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-321", "--help"
  end
end
