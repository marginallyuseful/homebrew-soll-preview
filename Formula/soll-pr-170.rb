class SollPr170 < Formula
  desc "Soll preview build (PR #170)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.170.1d804faa"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-1d804faa/soll-pr-170-macos-arm64"
    sha256 "cfb26172c11515726909ef1fb7a1371a4fae73a98bdff04264c2169c48dc0ed6"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-1d804faa/soll-pr-170-linux-arm64"
      sha256 "fe2c72ae5826cd96140a6e781cb0f12d3b285d5b0281e99e3ecc05cb157a9fa3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-1d804faa/soll-pr-170-linux-x64"
      sha256 "52102846ae614e69106e32c5c61ceeeea3206c734c253da51f9383c9bbeeb9e6"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-170"
  end

  def caveats
    <<~EOS
      Experimental build from PR #170.
      Do not use in production. The binary is installed as
      `soll-pr-170` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-170", "--help"
  end
end
