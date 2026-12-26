class SollPr320 < Formula
  desc "Soll preview build (PR #320)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.320.5f6def14"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-320-5f6def14/soll-pr-320-macos-arm64"
    sha256 "de3ea7b4e3be31ebbf438a5f3d829ec61f38dc53adf3d1803587f6beaf92cb31"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-320-5f6def14/soll-pr-320-linux-arm64"
      sha256 "2b3b20a84efbf6d07e7a8587eec6c6fa231af853539c54d8ad71f0814394e88e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-320-5f6def14/soll-pr-320-linux-x64"
      sha256 "c88da2406d54546660a7f36e17708e80c72a9de1481c62600d695c61441574b2"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-320"
  end

  def caveats
    <<~EOS
      Experimental build from PR #320.
      Do not use in production. The binary is installed as
      `soll-pr-320` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-320", "--help"
  end
end
