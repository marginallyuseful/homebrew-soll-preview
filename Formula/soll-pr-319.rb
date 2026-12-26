class SollPr319 < Formula
  desc "Soll preview build (PR #319)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.319.fc9f91c8"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-319-fc9f91c8/soll-pr-319-macos-arm64"
    sha256 "a9ac1639bd983db5688f9af5576bd8a9b1057e78bf822f00cf4b32f3e0d94868"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-319-fc9f91c8/soll-pr-319-linux-arm64"
      sha256 "3edc6a1a606b568b7643b57a71d2e17da4ee230221853bbbb3ec9d1285294c37"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-319-fc9f91c8/soll-pr-319-linux-x64"
      sha256 "a4b98387f565ecf22bda05a66de60c00cbc5966c806f0bf0e4fff5074ab63bba"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-319"
  end

  def caveats
    <<~EOS
      Experimental build from PR #319.
      Do not use in production. The binary is installed as
      `soll-pr-319` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-319", "--help"
  end
end
