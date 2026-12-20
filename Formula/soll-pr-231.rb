class SollPr231 < Formula
  desc "Soll preview build (PR #231)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.231.026170e7"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-231-026170e7/soll-pr-231-macos-arm64"
    sha256 "3a70cfaffe4d435ed5b88f7ae87f8510d8b47c7dd936d847c547c5d976324016"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-231-026170e7/soll-pr-231-linux-arm64"
      sha256 "541505723b261a2a6905916132ae241a61ba794fd15457ca6e92048c8bded954"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-231-026170e7/soll-pr-231-linux-x64"
      sha256 "2009492944f7c34cb55e61613c1eb5cb881f808de32d8f2e23bbf28ad1b75709"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-231"
  end

  def caveats
    <<~EOS
      Experimental build from PR #231.
      Do not use in production. The binary is installed as
      `soll-pr-231` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-231", "--help"
  end
end
