class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.ea5fa747"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-ea5fa747/soll-pr-148-macos-arm64"
    sha256 "8b27989f8d9290e06ea1b446cfb6a40380a7dbff6eac6ffe530346d38938cd08"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-ea5fa747/soll-pr-148-linux-arm64"
      sha256 "f56ee19b396cfc5f37326c4f74f2963e7e8ae21523a3712589083dc5dc660859"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-ea5fa747/soll-pr-148-linux-x64"
      sha256 "9d30d12470b8e827c84c5371b42a172b1d1d935ed5ffeff475eb4eb89841e513"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-148"
  end

  def caveats
    <<~EOS
      Experimental build from PR #148.
      Do not use in production. The binary is installed as
      `soll-pr-148` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-148", "--help"
  end
end
