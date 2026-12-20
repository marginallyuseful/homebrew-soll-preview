class SollPr228 < Formula
  desc "Soll preview build (PR #228)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.228.27c92b2b"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-228-27c92b2b/soll-pr-228-macos-arm64"
    sha256 "353169251b3a27439702bd39ffbe681b702ba207c74f97c6e48f847deee10204"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-228-27c92b2b/soll-pr-228-linux-arm64"
      sha256 "1f75894056c9ec6dbfecbf7746381b34abf87e9d984c5740a5a8a00969458607"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-228-27c92b2b/soll-pr-228-linux-x64"
      sha256 "1c54c81f6e8d87e2504bd172bb50974f88e4537df5df462358e4511561b5b1c4"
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
