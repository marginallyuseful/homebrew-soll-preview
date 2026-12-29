class SollPr322 < Formula
  desc "Soll preview build (PR #322)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.322.d01d5c99"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-322-d01d5c99/soll-pr-322-macos-arm64"
    sha256 "4549b463377020d2d4ac1983877393d8c97778e7df50ecf4e112a46e27672d38"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-322-d01d5c99/soll-pr-322-linux-arm64"
      sha256 "938d7038fc9c2615c72ffad21da543152643d31ae0d3f47a93d01b6d3b0c6690"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-322-d01d5c99/soll-pr-322-linux-x64"
      sha256 "7316a2d89a4dc9f1d6fb686e332fd86a079b8b3d390aa653c7c8f20304099f0c"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-322"
  end

  def caveats
    <<~EOS
      Experimental build from PR #322.
      Do not use in production. The binary is installed as
      `soll-pr-322` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-322", "--help"
  end
end
