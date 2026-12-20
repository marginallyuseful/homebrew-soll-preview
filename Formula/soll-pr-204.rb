class SollPr204 < Formula
  desc "Soll preview build (PR #204)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.204.d22c2000"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-204-d22c2000/soll-pr-204-macos-arm64"
    sha256 "7404ff11939ba6be481b14c206e786bc11a6af25fe4ba5c841f4795cac42c871"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-204-d22c2000/soll-pr-204-linux-arm64"
      sha256 "356b2e22aef40f974f757d64eb27045acd908fa4d998b8bd7af3a6fb69757e66"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-204-d22c2000/soll-pr-204-linux-x64"
      sha256 "1c3dc7f52736ec7fa6e77b29c427763418160655d088691e879bcf58ab88d2e8"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-204"
  end

  def caveats
    <<~EOS
      Experimental build from PR #204.
      Do not use in production. The binary is installed as
      `soll-pr-204` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-204", "--help"
  end
end
