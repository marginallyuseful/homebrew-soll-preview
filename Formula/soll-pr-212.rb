class SollPr212 < Formula
  desc "Soll preview build (PR #212)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.212.edb3a730"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-212-edb3a730/soll-pr-212-macos-arm64"
    sha256 "c0df578bb798f727b7320b7405983ea9059ad5b4f3b428fb95e6f8247c53b3e6"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-212-edb3a730/soll-pr-212-linux-arm64"
      sha256 "f28debb8ce7d305ff06447757bb8fdc4245c5b3ce0e3d320696f0a6db472b489"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-212-edb3a730/soll-pr-212-linux-x64"
      sha256 "c1fbc0528565de690b6d94e5a6d3e66ce278cff1ebf491baad49b1045dfde523"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-212"
  end

  def caveats
    <<~EOS
      Experimental build from PR #212.
      Do not use in production. The binary is installed as
      `soll-pr-212` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-212", "--help"
  end
end
