class SollPr176 < Formula
  desc "Soll preview build (PR #176)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.176.34d780a4"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-176-34d780a4/soll-pr-176-macos-arm64"
    sha256 "267a8b2798584a3538902037df13ab2f55be5cf0528aa5f339e01088deb489c3"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-176-34d780a4/soll-pr-176-linux-arm64"
      sha256 "cd4034d39179aceaa0deef255bb2247550b7834d743a34406a3a0eb8a55f2b85"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-176-34d780a4/soll-pr-176-linux-x64"
      sha256 "abb36ac9224c3131f85f99b8c74e75d2a1b3de54e0e8dc0ee06cc1a23225c03e"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-176"
  end

  def caveats
    <<~EOS
      Experimental build from PR #176.
      Do not use in production. The binary is installed as
      `soll-pr-176` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-176", "--help"
  end
end
