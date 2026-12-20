class SollPr198 < Formula
  desc "Soll preview build (PR #198)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.198.81b0946a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-198-81b0946a/soll-pr-198-macos-arm64"
    sha256 "926b01d21a24e949933f752459fd92e8a15786131e5555674680b16727016b70"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-198-81b0946a/soll-pr-198-linux-arm64"
      sha256 "82d9746686f773b92f023953a3f4eb9c498e859fce0da3d6cee3634816eb5e9c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-198-81b0946a/soll-pr-198-linux-x64"
      sha256 "8c755f52ab8d8cb38a31f8de8686bf5e1a21b422293389ab725859b32f1bc78b"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-198"
  end

  def caveats
    <<~EOS
      Experimental build from PR #198.
      Do not use in production. The binary is installed as
      `soll-pr-198` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-198", "--help"
  end
end
