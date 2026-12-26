class SollPr297 < Formula
  desc "Soll preview build (PR #297)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.297.5c42d840"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-297-5c42d840/soll-pr-297-macos-arm64"
    sha256 "371ca3fd1d60e08dc53800d4e59ecdc13241789af5ff27fabefdd9713f9037ee"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-297-5c42d840/soll-pr-297-linux-arm64"
      sha256 "cb5b4f894fedc8f715033fb98a0f76f80475d9308a0d6952f0c53f4d97fdc311"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-297-5c42d840/soll-pr-297-linux-x64"
      sha256 "d6053b5432956e963b7dba88196ea1edde57d6b8c31cd2b2f67d2f2ec85f34c4"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-297"
  end

  def caveats
    <<~EOS
      Experimental build from PR #297.
      Do not use in production. The binary is installed as
      `soll-pr-297` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-297", "--help"
  end
end
