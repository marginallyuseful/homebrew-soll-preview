class SollPr230 < Formula
  desc "Soll preview build (PR #230)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.230.25be41a6"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-230-25be41a6/soll-pr-230-macos-arm64"
    sha256 "c6e1688d0e7a1f919a81e97d915720311ffb57790053eb3b7e737faf18fec016"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-230-25be41a6/soll-pr-230-linux-arm64"
      sha256 "b2376f671966ca49cb778462df35e2a98591e004b0511ab4619817b1a55ab8c1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-230-25be41a6/soll-pr-230-linux-x64"
      sha256 "d243d4c2f0ea22b511c98bbecaceaced5f187bcc453e4099972473d94cfc4245"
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
