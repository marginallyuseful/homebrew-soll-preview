class SollPr238 < Formula
  desc "Soll preview build (PR #238)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.238.3080ebc9"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-238-3080ebc9/soll-pr-238-macos-arm64"
    sha256 "ce8aa978b5fbfdd1cc3bdb698da5e6d82b70184c07e22430e2d24c5ddb1fa623"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-238-3080ebc9/soll-pr-238-linux-arm64"
      sha256 "46cd42fa91333667a20763751b5e6720bcd0853f67d63547fc81529ece210e7d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-238-3080ebc9/soll-pr-238-linux-x64"
      sha256 "f5ccf719d4dd29d8bb5c9548bf6bf86b31d374ee31a0a8dcc6373c70d59d6450"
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
