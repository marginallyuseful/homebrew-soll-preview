class SollPr312 < Formula
  desc "Soll preview build (PR #312)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.312.0f52cfed"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-312-0f52cfed/soll-pr-312-macos-arm64"
    sha256 "21a7c327baf1aab00ec09010c7dc311a8c456e249238f82f3b08b812e39d3cc1"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-312-0f52cfed/soll-pr-312-linux-arm64"
      sha256 "15690a93f9dad617ad3768c45d8980d2dbcf31074df9f7f3a7630734db012c23"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-312-0f52cfed/soll-pr-312-linux-x64"
      sha256 "6adfc5c4fdffb4f94282227eb61288a42b07e0163e48d04451fb3db8ed64a029"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-312"
  end

  def caveats
    <<~EOS
      Experimental build from PR #312.
      Do not use in production. The binary is installed as
      `soll-pr-312` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-312", "--help"
  end
end
