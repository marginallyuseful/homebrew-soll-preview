class SollPr261 < Formula
  desc "Soll preview build (PR #261)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.261.bb131dca"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-261-bb131dca/soll-pr-261-macos-arm64"
    sha256 "e1a3901e0ca2d56ac30e0602598e7e8886dc28e577c0635860b8072b93447f05"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-261-bb131dca/soll-pr-261-linux-arm64"
      sha256 "5a448221138225ed7eb9eba58fb87461fe9c4f95f87354265eebac5638dffebe"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-261-bb131dca/soll-pr-261-linux-x64"
      sha256 "2316158f19bbe2c9b0e2d9cb45cd07a6a6d239c971bf04a47d86d3600ab6d989"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-261"
  end

  def caveats
    <<~EOS
      Experimental build from PR #261.
      Do not use in production. The binary is installed as
      `soll-pr-261` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-261", "--help"
  end
end
