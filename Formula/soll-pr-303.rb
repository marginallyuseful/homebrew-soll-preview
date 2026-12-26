class SollPr303 < Formula
  desc "Soll preview build (PR #303)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.303.6628c036"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-303-6628c036/soll-pr-303-macos-arm64"
    sha256 "6eaa0076e506d8667fc7795dfd76694c14e22c4ffbba3c36920a52b8c953420a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-303-6628c036/soll-pr-303-linux-arm64"
      sha256 "884d586a6d3f574c0d3320498f71035f30c89fc4fbeaba7cb1735fbe277653e7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-303-6628c036/soll-pr-303-linux-x64"
      sha256 "9543cc88b7dd7281b0b542ce71fc6c80b3a0fdbc4777733c60210aa5c8054817"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-303"
  end

  def caveats
    <<~EOS
      Experimental build from PR #303.
      Do not use in production. The binary is installed as
      `soll-pr-303` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-303", "--help"
  end
end
