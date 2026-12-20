class SollPr198 < Formula
  desc "Soll preview build (PR #198)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.198.1b58a16a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-198-1b58a16a/soll-pr-198-macos-arm64"
    sha256 "8d0a0f6d022fc3017de7e3a2c84089df1ced497e6840b4f4c07d9d699957fa9a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-198-1b58a16a/soll-pr-198-linux-arm64"
      sha256 "b0a0be5c0b886ebaff24470447d43c62c5fc9eaa1da0cabdab7e4324d7f6d12d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-198-1b58a16a/soll-pr-198-linux-x64"
      sha256 "e4e527afce344fbf2065e1046e912b10ec336be10c10c956932bf241802770eb"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-198"
  end

  def caveats
    <<~EOS
      Experimental build from PR #198.
      Do not use in production. The binary is installed as
      `soll-pr-198` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-198", "--help"
  end
end
