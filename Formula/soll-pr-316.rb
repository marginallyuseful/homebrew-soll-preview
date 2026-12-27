class SollPr316 < Formula
  desc "Soll preview build (PR #316)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.316.189ff5a1"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-189ff5a1/soll-pr-316-macos-arm64"
    sha256 "da9da16edca169583e0e76c94bf0d8cfbca047f555683a230a80242429efdb86"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-189ff5a1/soll-pr-316-linux-arm64"
      sha256 "4e96d84ef7fdefcc6b46680e4a87b8429a19b8eb23ece9df7dd4a0442d8e1db5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-189ff5a1/soll-pr-316-linux-x64"
      sha256 "652b003fa870ae916f6f49f215c6b4c2c9c9bc01a9311104112f8ef4a717f701"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-316"
  end

  def caveats
    <<~EOS
      Experimental build from PR #316.
      Do not use in production. The binary is installed as
      `soll-pr-316` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-316", "--help"
  end
end
