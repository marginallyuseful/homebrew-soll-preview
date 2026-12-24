class SollPr260 < Formula
  desc "Soll preview build (PR #260)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.260.99f05ee8"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-260-99f05ee8/soll-pr-260-macos-arm64"
    sha256 "b22df04a5e40f72a79a4690f89a21e954e693e887c4d03861066264143005cd9"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-260-99f05ee8/soll-pr-260-linux-arm64"
      sha256 "5b0c967ae125a7303af52f235a4c3cce39d1ec104089761707c1c363272689e5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-260-99f05ee8/soll-pr-260-linux-x64"
      sha256 "4b2b5f5a7ccd4f8c28e6b15dc86857ffcacd5cd72542443a10e501b6a7ae43f5"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-260"
  end

  def caveats
    <<~EOS
      Experimental build from PR #260.
      Do not use in production. The binary is installed as
      `soll-pr-260` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-260", "--help"
  end
end
