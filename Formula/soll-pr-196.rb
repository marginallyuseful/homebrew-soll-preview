class SollPr196 < Formula
  desc "Soll preview build (PR #196)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.196.f9459a05"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-196-f9459a05/soll-pr-196-macos-arm64"
    sha256 "4d5da893e7de14b03a372acd232dee900b8b8f9836073a960606a20313512b39"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-196-f9459a05/soll-pr-196-linux-arm64"
      sha256 "79432ec97d03738c9ac544a6dc10ef0658abc57826231f6f42b19f9356c3e263"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-196-f9459a05/soll-pr-196-linux-x64"
      sha256 "756f435fb45a2d48d85d31b5c4bc2478f5511c2d3e692448a825caee5d056e20"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-196"
  end

  def caveats
    <<~EOS
      Experimental build from PR #196.
      Do not use in production. The binary is installed as
      `soll-pr-196` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-196", "--help"
  end
end
