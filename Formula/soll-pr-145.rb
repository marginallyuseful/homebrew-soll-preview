class SollPr145 < Formula
  desc "Soll preview build (PR #145)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.145.e68e441d"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-145-e68e441d/soll-pr-145-macos-arm64"
    sha256 "b985a331c324fab0cc15b234fb2c5c06737b6236b0866947335289381a5b2663"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-145-e68e441d/soll-pr-145-linux-arm64"
      sha256 "4e17ace161248ebda25c9e65bafac6db1a4919fc980411aa5f8032a013364d76"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-145-e68e441d/soll-pr-145-linux-x64"
      sha256 "662c36ba6107a1b49511fe0c72f4fb04e29c43b2f23fa22286dba06d4a502bfd"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-145"
  end

  def caveats
    <<~EOS
      Experimental build from PR #145.
      Do not use in production. The binary is installed as
      `soll-pr-145` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-145", "--help"
  end
end
