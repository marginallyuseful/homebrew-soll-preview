class SollPr205 < Formula
  desc "Soll preview build (PR #205)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.205.fc64972e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-205-fc64972e/soll-pr-205-macos-arm64"
    sha256 "16b4fa679c22221f5af80d7335223d70d91c8c1de7ae32e688de3400e399bcef"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-205-fc64972e/soll-pr-205-linux-arm64"
      sha256 "8a0dfff13650d6c19bc5c18fd3c3945c5c7e75251a2aa925a5f3b8f95479fe09"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-205-fc64972e/soll-pr-205-linux-x64"
      sha256 "8e5cb18081b9009beca5fb77e79be97a9084a6bcce2e2827d0f83f52dd478507"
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
