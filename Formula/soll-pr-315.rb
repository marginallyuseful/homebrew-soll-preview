class SollPr315 < Formula
  desc "Soll preview build (PR #315)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.315.150c275a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-315-150c275a/soll-pr-315-macos-arm64"
    sha256 "9fbf22611c620bd1fb1315399c5dcf2fc1ba0d241b9a5fe6ba2c10c9c53ff9f1"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-315-150c275a/soll-pr-315-linux-arm64"
      sha256 "92125ea4f17c61e902e392c98f89a72b7e5d816b331ecb194988e7574dc83e87"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-315-150c275a/soll-pr-315-linux-x64"
      sha256 "2f7bd5fc727858362913df5bb4e6b4b3b3c628ee32864c3792792152b53ad3ad"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-315"
  end

  def caveats
    <<~EOS
      Experimental build from PR #315.
      Do not use in production. The binary is installed as
      `soll-pr-315` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-315", "--help"
  end
end
