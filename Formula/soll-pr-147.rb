class SollPr147 < Formula
  desc "Soll preview build (PR #147)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.147.eb9c1ee6"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-eb9c1ee6/soll-pr-147-macos-arm64"
    sha256 "7e8aa99912bae5c5467b8062db210f51496b44c22115f7c638ee5555f79dafd9"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-eb9c1ee6/soll-pr-147-linux-arm64"
      sha256 "f251a3cde64e29da18fd55e6e92c2ab123b8e467226f26a5f4ebce7ab22e74d0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-eb9c1ee6/soll-pr-147-linux-x64"
      sha256 "64789b08007c148b989e8acffc3b230404591e47b1ac60d0fc2921636c2fe52b"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-147"
  end

  def caveats
    <<~EOS
      Experimental build from PR #147.
      Do not use in production. The binary is installed as
      `soll-pr-147` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-147", "--help"
  end
end
