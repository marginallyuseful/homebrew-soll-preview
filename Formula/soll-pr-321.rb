class SollPr321 < Formula
  desc "Soll preview build (PR #321)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.321.89f638d3"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-321-89f638d3/soll-pr-321-macos-arm64"
    sha256 "11afaa8b8461dba6243b2940092c2e1b1faa8f157f5bef404609b6a43133acea"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-321-89f638d3/soll-pr-321-linux-arm64"
      sha256 "2b015a5a6e064fba9fbd125394eda75cf4ac527ebd043c62c48d7328e92dbc3b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-321-89f638d3/soll-pr-321-linux-x64"
      sha256 "831633b820b99beeb74b4dafe013c95cd31437085ff5ea8fcd2b023f4e78e6ad"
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
