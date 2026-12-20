class SollPr238 < Formula
  desc "Soll preview build (PR #238)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.238.b1f65c82"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-238-b1f65c82/soll-pr-238-macos-arm64"
    sha256 "049ee027b7d06dab0bcad8568df07a4b4dcd1005cfb0d34f54274313a125985f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-238-b1f65c82/soll-pr-238-linux-arm64"
      sha256 "c76b5c14472d88a0b72aba37dd8e47e3999032c67f4e8da597c9ec38d832f802"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-238-b1f65c82/soll-pr-238-linux-x64"
      sha256 "9cc247fef2ea405a9849ad28c5c5ad4de21793b455576f902846a252c34d48ce"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-238"
  end

  def caveats
    <<~EOS
      Experimental build from PR #238.
      Do not use in production. The binary is installed as
      `soll-pr-238` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-238", "--help"
  end
end
