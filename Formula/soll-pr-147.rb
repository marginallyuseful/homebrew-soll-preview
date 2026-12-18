class SollPr147 < Formula
  desc "Soll preview build (PR #147)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.147.1a186609"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-1a186609/soll-pr-147-macos-arm64"
    sha256 "4b9c61cb742f47e9ad1749638dc0fa8e6a298a73062b3ebbaa05acd1a5efb593"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-1a186609/soll-pr-147-linux-arm64"
      sha256 "30abe78dd5fa5c38a1986d2424291f4a5e96c0ba8d69f57deb3b149d11fde9b7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-1a186609/soll-pr-147-linux-x64"
      sha256 "1153dbe50e5936637ebef502fdfa2be5e1ca3d228efaf94abbd0c663b35a0d08"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-147"
  end

  def caveats
    <<~EOS
      Experimental build from PR #147.
      Do not use in production. The binary is installed as
      `soll-pr-147` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-147", "--help"
  end
end
