class SollPr203 < Formula
  desc "Soll preview build (PR #203)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.203.ef516bbf"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-203-ef516bbf/soll-pr-203-macos-arm64"
    sha256 "0c1ac73edc8c8ebfcd53868ccfc0e0e0cd19ff1ba8e1d171441a351ec7f21949"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-203-ef516bbf/soll-pr-203-linux-arm64"
      sha256 "8ed5cc54efc12e00b9bd5e07eec152f5df017aaff5d67dc3e5096d904cf19066"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-203-ef516bbf/soll-pr-203-linux-x64"
      sha256 "0b09b5a62141a59d3920158daf38f6ecf097ee6355445892c254c888554962f5"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-203"
  end

  def caveats
    <<~EOS
      Experimental build from PR #203.
      Do not use in production. The binary is installed as
      `soll-pr-203` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-203", "--help"
  end
end
