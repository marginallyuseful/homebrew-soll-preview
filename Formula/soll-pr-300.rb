class SollPr300 < Formula
  desc "Soll preview build (PR #300)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.300.73ba5507"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-300-73ba5507/soll-pr-300-macos-arm64"
    sha256 "708a5608dc84d9a7c56f50991a090aff41407a7eb4daa33f764fbeb570dd4993"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-300-73ba5507/soll-pr-300-linux-arm64"
      sha256 "16dc4054e2160d4b4d367f73322ef0d43aeedf65259096c9a8094d2051fdd30f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-300-73ba5507/soll-pr-300-linux-x64"
      sha256 "0d58ccebd3422876ac50fbdfe06e370d46e74caf1fc989d9e15306aab0c90289"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-300"
  end

  def caveats
    <<~EOS
      Experimental build from PR #300.
      Do not use in production. The binary is installed as
      `soll-pr-300` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-300", "--help"
  end
end
