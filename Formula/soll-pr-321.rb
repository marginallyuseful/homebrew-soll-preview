class SollPr321 < Formula
  desc "Soll preview build (PR #321)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.321.0c5d8a4c"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-321-0c5d8a4c/soll-pr-321-macos-arm64"
    sha256 "921843a9e6b2370ed10a7fba59acc0f7ec8a570e83d5aac94fbbdbd5c16c211d"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-321-0c5d8a4c/soll-pr-321-linux-arm64"
      sha256 "5d4e4f3d459460655429b0e4a078d56c69e6ec98dd54668ad48891e5bc8189ae"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-321-0c5d8a4c/soll-pr-321-linux-x64"
      sha256 "b18fe3626311afde12f54611020bd5b3cc39247f19b086e7a4ae724bbd72543e"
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
