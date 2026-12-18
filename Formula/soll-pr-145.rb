class SollPr145 < Formula
  desc "Soll preview build (PR #145)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.145.a767086a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-145-a767086a/soll-pr-145-macos-arm64"
    sha256 "475c1ef8cc2ffad2e0214b2a4ebd6fbfdf605300f1e1c60a396a609ea2b00894"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-145-a767086a/soll-pr-145-linux-arm64"
      sha256 "a805e3bd74230240891c48d934718e0e5125ad747704760de0b01f329fe50199"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-145-a767086a/soll-pr-145-linux-x64"
      sha256 "cdd3f17b9ed5bdbc29bcc27fbaba56de20b981ed60ca5434ecd0b074dc6bff6c"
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
