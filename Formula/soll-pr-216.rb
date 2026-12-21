class SollPr216 < Formula
  desc "Soll preview build (PR #216)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.216.c2c6494f"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-216-c2c6494f/soll-pr-216-macos-arm64"
    sha256 "7f0eb1d3e3285c611ce3b0d06b7f800c54447a8efc7432a4f4482dc958a06e9e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-216-c2c6494f/soll-pr-216-linux-arm64"
      sha256 "525e150236ef05925573b3cbbbd7e8dc9ac0abd52f91156c5106295aec5f28e4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-216-c2c6494f/soll-pr-216-linux-x64"
      sha256 "4e38ed1528c6ef11b59e317fd1f2219d69d8d53e26ab73c25d0f1fbc1754375c"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-216"
  end

  def caveats
    <<~EOS
      Experimental build from PR #216.
      Do not use in production. The binary is installed as
      `soll-pr-216` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-216", "--help"
  end
end
