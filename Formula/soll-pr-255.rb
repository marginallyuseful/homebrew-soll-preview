class SollPr255 < Formula
  desc "Soll preview build (PR #255)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.255.58c527b6"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-58c527b6/soll-pr-255-macos-arm64"
    sha256 "4b1b7db1e173dfe2bae6bf762f34b7384f5c949660bd4a84f6aa1819dd01258a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-58c527b6/soll-pr-255-linux-arm64"
      sha256 "d4eadc199dac64704582cd61ba77058df758ddd199824cd1b4fc129a626ebe58"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-58c527b6/soll-pr-255-linux-x64"
      sha256 "3d1cd94f0dfe6f7e9e365f5b9220704c888332dbf1de180d800bc124dc5bd7df"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-255"
  end

  def caveats
    <<~EOS
      Experimental build from PR #255.
      Do not use in production. The binary is installed as
      `soll-pr-255` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-255", "--help"
  end
end
