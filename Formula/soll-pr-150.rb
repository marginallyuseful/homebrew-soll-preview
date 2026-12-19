class SollPr150 < Formula
  desc "Soll preview build (PR #150)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.150.5a26e3fc"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-150-5a26e3fc/soll-pr-150-macos-arm64"
    sha256 "8ec10fb30e7360ff7347c457a6169ba7b74c8ee9ec16c1c40749420a4ddc2f46"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-150-5a26e3fc/soll-pr-150-linux-arm64"
      sha256 "7e9a990433283dca55853ebe099ed4c7b28dbcb7d052681b95444873bd37b324"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-150-5a26e3fc/soll-pr-150-linux-x64"
      sha256 "9fa22701c434f6556f0197867ab70de606de5e2e5f9bf4a1f6d8b37ebd0ee7aa"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-150"
  end

  def caveats
    <<~EOS
      Experimental build from PR #150.
      Do not use in production. The binary is installed as
      `soll-pr-150` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-150", "--help"
  end
end
