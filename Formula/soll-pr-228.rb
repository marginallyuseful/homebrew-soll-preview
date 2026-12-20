class SollPr228 < Formula
  desc "Soll preview build (PR #228)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.228.58d8196a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-228-58d8196a/soll-pr-228-macos-arm64"
    sha256 "c7a8b41c5fb6fc4962e936e4b035191f0ae23d5438e7b20d6ad40ab936805ed8"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-228-58d8196a/soll-pr-228-linux-arm64"
      sha256 "4ce2400c432ca78c8fe0ba5f03bb37679bd4535ea55ffeb7678a16abf8446eb7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-228-58d8196a/soll-pr-228-linux-x64"
      sha256 "285a39a3df29faa4557354f14d542fd7e2d8b404f5361eaded3753fa9195a3ec"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-228"
  end

  def caveats
    <<~EOS
      Experimental build from PR #228.
      Do not use in production. The binary is installed as
      `soll-pr-228` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-228", "--help"
  end
end
