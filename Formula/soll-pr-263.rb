class SollPr263 < Formula
  desc "Soll preview build (PR #263)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.263.80b618c3"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-80b618c3/soll-pr-263-macos-arm64"
    sha256 "07e696632ebe5e5d7591e4446fab4f26ddca2289370190fb73798480e3d375ca"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-80b618c3/soll-pr-263-linux-arm64"
      sha256 "400fe2e0d6a3b4d022fd88c78d3f2d313aaa0b61280757e1ed5c369f88b2f8cf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-80b618c3/soll-pr-263-linux-x64"
      sha256 "d36208e13150343f53e491cd11851303ddd4b06f486d7f28a0ecd8ce94e075d0"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-263"
  end

  def caveats
    <<~EOS
      Experimental build from PR #263.
      Do not use in production. The binary is installed as
      `soll-pr-263` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-263", "--help"
  end
end
