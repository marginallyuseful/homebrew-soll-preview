class SollPr290 < Formula
  desc "Soll preview build (PR #290)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.290.8538b932"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-290-8538b932/soll-pr-290-macos-arm64"
    sha256 "4ec7be6ced3f8834fb3b7d9f0dd9297057031467737cb416ea4c12f1a514e79c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-290-8538b932/soll-pr-290-linux-arm64"
      sha256 "82e560c00736678db2d1792478bc164444fa6086dc58bf1e6a1ecf16e5b7457f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-290-8538b932/soll-pr-290-linux-x64"
      sha256 "51dab891738d067f1e9d5fa3d7acf3df33a19b059902829d599f443377d7ffa3"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-290"
  end

  def caveats
    <<~EOS
      Experimental build from PR #290.
      Do not use in production. The binary is installed as
      `soll-pr-290` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-290", "--help"
  end
end
