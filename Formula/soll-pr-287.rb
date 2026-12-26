class SollPr287 < Formula
  desc "Soll preview build (PR #287)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.287.2ff1a4b7"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-287-2ff1a4b7/soll-pr-287-macos-arm64"
    sha256 "94bcf3ada69f0a6b960fd4449e096996b2186ee0f342526e0e0096d52a9401aa"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-287-2ff1a4b7/soll-pr-287-linux-arm64"
      sha256 "53c4ba38f016f1d256fca21fb257f2a6808515687e40a3cd90f23116e9c38f9d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-287-2ff1a4b7/soll-pr-287-linux-x64"
      sha256 "f0350f58109ae44840449e7412ef11ddae7faa4205c756a0bcd6e9005bd5e4ab"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-287"
  end

  def caveats
    <<~EOS
      Experimental build from PR #287.
      Do not use in production. The binary is installed as
      `soll-pr-287` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-287", "--help"
  end
end
