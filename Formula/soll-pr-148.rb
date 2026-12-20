class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.a593b4c3"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-a593b4c3/soll-pr-148-macos-arm64"
    sha256 "c32a1e1593c65939b601f01f7117349896364e680af5117a8b73b84219cc684a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-a593b4c3/soll-pr-148-linux-arm64"
      sha256 "91df957056f67850b171a835a57e54b5dc665661474350c9bc0c39b4f94c90c8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-a593b4c3/soll-pr-148-linux-x64"
      sha256 "da0e948e2629723f6a791b64a7a539fffc5ac3bd55fc37d7268a7f71d5812edb"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-148"
  end

  def caveats
    <<~EOS
      Experimental build from PR #148.
      Do not use in production. The binary is installed as
      `soll-pr-148` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-148", "--help"
  end
end
