class SollPr202 < Formula
  desc "Soll preview build (PR #202)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.202.f20e7616"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-202-f20e7616/soll-pr-202-macos-arm64"
    sha256 "f82978df85e0e5a4a1aec75df01318186572c29ced5f660e53732e11d7ef56c6"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-202-f20e7616/soll-pr-202-linux-arm64"
      sha256 "ee4134a262db10409c3b7b82a39ffee82fe7689a4325aa5c70a2ceab28ef924f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-202-f20e7616/soll-pr-202-linux-x64"
      sha256 "cecf949cab84ab62cfcf922f14c507479ec551b8afa7d70ae2c7ec39e3a9cc43"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-202"
  end

  def caveats
    <<~EOS
      Experimental build from PR #202.
      Do not use in production. The binary is installed as
      `soll-pr-202` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-202", "--help"
  end
end
