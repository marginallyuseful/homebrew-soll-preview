class SollPr195 < Formula
  desc "Soll preview build (PR #195)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.195.fecf4e30"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-195-fecf4e30/soll-pr-195-macos-arm64"
    sha256 "791ecacdbcd19d280d4471cd0b6450286f2effe59ae6589e9fc738e648c08a0d"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-195-fecf4e30/soll-pr-195-linux-arm64"
      sha256 "1dd4a920289daa5d79a19f96b8ed95a673270546aedaeba4f3fdf90e19ab460a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-195-fecf4e30/soll-pr-195-linux-x64"
      sha256 "4e76c38c13b8df38c32be4e45a81762fc4e73293cf30d5366c131cb8a012c876"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-195"
  end

  def caveats
    <<~EOS
      Experimental build from PR #195.
      Do not use in production. The binary is installed as
      `soll-pr-195` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-195", "--help"
  end
end
