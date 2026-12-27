class SollPr316 < Formula
  desc "Soll preview build (PR #316)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.316.cfc2190c"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-cfc2190c/soll-pr-316-macos-arm64"
    sha256 "d6676f3ef73005e9d47246b6012dcad18f690b50de8481edc0378f36af12195e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-cfc2190c/soll-pr-316-linux-arm64"
      sha256 "0f2a7d31f5073fe3726511b93780d527cc5438ea050edcda9979a4cab9151921"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-316-cfc2190c/soll-pr-316-linux-x64"
      sha256 "8e0087ec518d1dfc8e9ad000fd14f1c16849ec5b5083f0370b104992d872bc8a"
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
