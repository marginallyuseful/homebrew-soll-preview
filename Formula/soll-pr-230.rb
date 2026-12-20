class SollPr230 < Formula
  desc "Soll preview build (PR #230)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.230.4360c758"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-230-4360c758/soll-pr-230-macos-arm64"
    sha256 "79caba395e281fb5a6069001890e5075b60f6dd8bbd96adb5c493cd25ece35b9"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-230-4360c758/soll-pr-230-linux-arm64"
      sha256 "1ba6c882428fd9be1b22e4452423af7fc9022d447558c7343cf188af76d0bd86"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-230-4360c758/soll-pr-230-linux-x64"
      sha256 "6cce082c22de48fdbd00adda25236409f408d03442a6cb441e9ca42c68488bca"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-230"
  end

  def caveats
    <<~EOS
      Experimental build from PR #230.
      Do not use in production. The binary is installed as
      `soll-pr-230` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-230", "--help"
  end
end
