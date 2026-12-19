class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.97622d55"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-97622d55/soll-pr-148-macos-arm64"
    sha256 "51fe759c6ed4bf1557f2fdbf41cd19cabcfef4e90a1970370a32680265ded1ab"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-97622d55/soll-pr-148-linux-arm64"
      sha256 "84b34e465acda3ea219a2bfc31f939e3585e5c2d2739a15407a6cd416244c091"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-97622d55/soll-pr-148-linux-x64"
      sha256 "69ec535a4efe052cefba4ce755b92c5c30ca173d3fe76b4b6bddf3384857e80a"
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
