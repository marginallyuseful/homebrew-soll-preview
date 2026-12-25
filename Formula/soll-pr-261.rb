class SollPr261 < Formula
  desc "Soll preview build (PR #261)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.261.cdfa8215"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-261-cdfa8215/soll-pr-261-macos-arm64"
    sha256 "b19de08f648166c0d87ad3e50dcd23aa862417346cab7b5f50b45ff14ec09e20"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-261-cdfa8215/soll-pr-261-linux-arm64"
      sha256 "8b307617d35d596e84faaa2fde9db909def023471d64c66991b8602fc9e24a2d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-261-cdfa8215/soll-pr-261-linux-x64"
      sha256 "876999d790926ea3c6b825a448870167ce6489a291a75dccf850259f5c1920a8"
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
