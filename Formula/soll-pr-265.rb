class SollPr265 < Formula
  desc "Soll preview build (PR #265)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.265.8aa1ef28"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-265-8aa1ef28/soll-pr-265-macos-arm64"
    sha256 "ea3694a39fa74042abcad1f9686570e926ad5ff08fb6876a507fbdc910e7f518"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-265-8aa1ef28/soll-pr-265-linux-arm64"
      sha256 "04ca42eb0cfba3dd3b72000540ae599cf2c259d41c179c8cc785fc737de32bbf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-265-8aa1ef28/soll-pr-265-linux-x64"
      sha256 "c51c49a881585a93638164a7a29b6860ad64c786e4deda255a1f8d6982d51d66"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-265"
  end

  def caveats
    <<~EOS
      Experimental build from PR #265.
      Do not use in production. The binary is installed as
      `soll-pr-265` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-265", "--help"
  end
end
