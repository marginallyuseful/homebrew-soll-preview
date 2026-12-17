class SollPr139 < Formula
  desc "Soll preview build (PR #139)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.139.6953d6b6"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-139-6953d6b6/soll-pr-139-macos-arm64"
    sha256 "ff2c1cf0fee63ce173af80e95af3edc061335a3fdf7a722c1dd96e444bf330f5"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-139-6953d6b6/soll-pr-139-linux-arm64"
      sha256 "265d098e80cc1507ef95991d97b19d2905d82336bb3e0b35a2a5957554105ef2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-139-6953d6b6/soll-pr-139-linux-x64"
      sha256 "ffa9e48552600f1053360ddbc4c1f77fd02d34b8e8e2ec18d16cb833bc083d0e"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-139"
  end

  def caveats
    <<~EOS
      Experimental build from PR #139.
      Do not use in production. The binary is installed as
      `soll-pr-139` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-139", "--help"
  end
end
