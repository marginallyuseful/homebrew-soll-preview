class SollPr238 < Formula
  desc "Soll preview build (PR #238)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.238.10b54d6a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-238-10b54d6a/soll-pr-238-macos-arm64"
    sha256 "c8d793d6dc11597aa198605c9b39530e55267f110f4a4441c756fb7c9b7e9805"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-238-10b54d6a/soll-pr-238-linux-arm64"
      sha256 "a9957f35aff8bce2ed1d53bebb1aa7396323b7ce1a6d754e1e3a55e5a155a3df"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-238-10b54d6a/soll-pr-238-linux-x64"
      sha256 "9936fbc6113c3d4564417ec1b89dc2202fbef68ce07afafe3ad0875f280af983"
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
