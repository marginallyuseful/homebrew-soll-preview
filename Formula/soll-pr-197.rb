class SollPr197 < Formula
  desc "Soll preview build (PR #197)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.197.1c4fc7b2"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-197-1c4fc7b2/soll-pr-197-macos-arm64"
    sha256 "8b51fd37b97ccae317d0ae7b82333d9b11d2f8b0fec42e8ffe8de859e3489386"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-197-1c4fc7b2/soll-pr-197-linux-arm64"
      sha256 "993d187726fd4599293b8194e51e32c3bcb2a109b7513549a55116a4552f316d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-197-1c4fc7b2/soll-pr-197-linux-x64"
      sha256 "a24625c4b763690d3a675c7fba1525b9c8d2b4489c30628a5d3c4f77811f44c3"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-197"
  end

  def caveats
    <<~EOS
      Experimental build from PR #197.
      Do not use in production. The binary is installed as
      `soll-pr-197` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-197", "--help"
  end
end
