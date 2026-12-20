class SollPr146 < Formula
  desc "Soll preview build (PR #146)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.146.14eeda0a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-146-14eeda0a/soll-pr-146-macos-arm64"
    sha256 "791ecacdbcd19d280d4471cd0b6450286f2effe59ae6589e9fc738e648c08a0d"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-146-14eeda0a/soll-pr-146-linux-arm64"
      sha256 "1dd4a920289daa5d79a19f96b8ed95a673270546aedaeba4f3fdf90e19ab460a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-146-14eeda0a/soll-pr-146-linux-x64"
      sha256 "4e76c38c13b8df38c32be4e45a81762fc4e73293cf30d5366c131cb8a012c876"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-146"
  end

  def caveats
    <<~EOS
      Experimental build from PR #146.
      Do not use in production. The binary is installed as
      `soll-pr-146` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-146", "--help"
  end
end
