class SollPr228 < Formula
  desc "Soll preview build (PR #228)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.228.f33e38ea"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-228-f33e38ea/soll-pr-228-macos-arm64"
    sha256 "1948c1b01da0101c0524c4ab9271e16ace4dbab536404095370886174cce7b39"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-228-f33e38ea/soll-pr-228-linux-arm64"
      sha256 "18cbe867ccb5da7b157b0497aa38718151a614d0cd798a951f1d158bd2b533b0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-228-f33e38ea/soll-pr-228-linux-x64"
      sha256 "152e11c2b5ef71c2215c7e21c41d34ab8e1ad4db77c2c88de72d3ed51fb2ef79"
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
