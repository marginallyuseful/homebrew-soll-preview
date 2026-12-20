class SollPr170 < Formula
  desc "Soll preview build (PR #170)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.170.a355ddf4"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-a355ddf4/soll-pr-170-macos-arm64"
    sha256 "fc70ab20959853bf525daf1f077e807d88bf874a9799faff4a8e2a76efb83fc2"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-a355ddf4/soll-pr-170-linux-arm64"
      sha256 "a211eefb8abab1088ca51bccab864e4dc8ec7a3b274fc8a9bdb326b94df8b74e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-a355ddf4/soll-pr-170-linux-x64"
      sha256 "8fe67db233b25b1e25717c3bf303d9fc4ea7f53e5e7d778a85eff894d1e88cd7"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-170"
  end

  def caveats
    <<~EOS
      Experimental build from PR #170.
      Do not use in production. The binary is installed as
      `soll-pr-170` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-170", "--help"
  end
end
