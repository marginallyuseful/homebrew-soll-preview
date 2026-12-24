class SollPr255 < Formula
  desc "Soll preview build (PR #255)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.255.dc51c1b9"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-dc51c1b9/soll-pr-255-macos-arm64"
    sha256 "e8f71a3a129f291a3a0f364ba3d156238a4b9eb72f821152efd7ca5b807ca975"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-dc51c1b9/soll-pr-255-linux-arm64"
      sha256 "7dcc0f806ea1000bbae8192b8688f21ac8642210f3e269dfa0b9aca2b3c1684e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-dc51c1b9/soll-pr-255-linux-x64"
      sha256 "76b1f490915fc761b20d1a21a62c51db75929fc462603dcade977cc89d488b32"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-255"
  end

  def caveats
    <<~EOS
      Experimental build from PR #255.
      Do not use in production. The binary is installed as
      `soll-pr-255` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-255", "--help"
  end
end
