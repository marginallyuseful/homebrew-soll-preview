class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.9eed3938"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-9eed3938/soll-pr-148-macos-arm64"
    sha256 "83589e95689eb2a6c9508366b87fa2b82302e461d8777141a8423f3e59eff7bb"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-9eed3938/soll-pr-148-linux-arm64"
      sha256 "7f3e3ae19e0d8f59804a8bfb79988e8ccbf28383cc7f12f2b380dd045aab6733"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-9eed3938/soll-pr-148-linux-x64"
      sha256 "f72ca1e4777f1908241320973f0c5b53dd3e0437509c63cc6cf20543c643b8e5"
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
