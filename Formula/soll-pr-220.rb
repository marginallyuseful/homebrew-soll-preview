class SollPr220 < Formula
  desc "Soll preview build (PR #220)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.220.7232da7e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-220-7232da7e/soll-pr-220-macos-arm64"
    sha256 "07bda26f225bc067d4ee6278810e17b7a909119891e0bad065aea17434f93c5e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-220-7232da7e/soll-pr-220-linux-arm64"
      sha256 "f1724cb0caabd610c7a772b422c069c31f59e06d67e41ffc0c259788674cd901"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-220-7232da7e/soll-pr-220-linux-x64"
      sha256 "e3b007cc6db99abd73c72e1c0954f260057d2a958bc83a5c3538da5df0eb4e6e"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-220"
  end

  def caveats
    <<~EOS
      Experimental build from PR #220.
      Do not use in production. The binary is installed as
      `soll-pr-220` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-220", "--help"
  end
end
