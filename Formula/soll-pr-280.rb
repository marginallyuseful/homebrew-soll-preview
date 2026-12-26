class SollPr280 < Formula
  desc "Soll preview build (PR #280)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.280.b3642da8"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-280-b3642da8/soll-pr-280-macos-arm64"
    sha256 "c1413fc9d1f9a03b2d91953ae3b1cc549bd29f1c0db7a4ee89ca5368c7bba8e7"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-280-b3642da8/soll-pr-280-linux-arm64"
      sha256 "e4c9a9dc8178bf8201a576b390a357019ee824f0f9fabc5a3b84cd66a19941a0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-280-b3642da8/soll-pr-280-linux-x64"
      sha256 "e0eb7dd4b97b62d8656f439684a1a39bd0652fcf13b90b4bec38611f22584f97"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-280"
  end

  def caveats
    <<~EOS
      Experimental build from PR #280.
      Do not use in production. The binary is installed as
      `soll-pr-280` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-280", "--help"
  end
end
