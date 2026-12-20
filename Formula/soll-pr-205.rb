class SollPr205 < Formula
  desc "Soll preview build (PR #205)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.205.08cf008c"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-205-08cf008c/soll-pr-205-macos-arm64"
    sha256 "cfe983f006fc7aad39bd71e9296d2aaa4e0de36f6c1a947cf28eabaf0a8e9998"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-205-08cf008c/soll-pr-205-linux-arm64"
      sha256 "6358fdc28213a708c2a1ff2f59c4fad8e4afc085f85690ab30d0f0f1730eccbe"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-205-08cf008c/soll-pr-205-linux-x64"
      sha256 "2e0de360c099a516edc041831d68df0dba266c0200c42b77529e1e095dfd080b"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-205"
  end

  def caveats
    <<~EOS
      Experimental build from PR #205.
      Do not use in production. The binary is installed as
      `soll-pr-205` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-205", "--help"
  end
end
