class SollPr321 < Formula
  desc "Soll preview build (PR #321)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.321.3e1e7967"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-321-3e1e7967/soll-pr-321-macos-arm64"
    sha256 "c1012c007379ed3c1f52deca1676548f404c30b57c71f088ebaf361136989c5d"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-321-3e1e7967/soll-pr-321-linux-arm64"
      sha256 "ae092128188bcfae8fa53b6e85d4318c6c829d135059e67524303529e6e48f86"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-321-3e1e7967/soll-pr-321-linux-x64"
      sha256 "69278cd6528666c3486f3518c7f3f5dfd221e7f181ef0300b73606ef39885828"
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
