class SollPr267 < Formula
  desc "Soll preview build (PR #267)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.267.f2206100"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-267-f2206100/soll-pr-267-macos-arm64"
    sha256 "3ff274f4067c034c2ee9a968b5564ec0305368751ac589fd3b2d48e913d01890"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-267-f2206100/soll-pr-267-linux-arm64"
      sha256 "79a3f81fb4bdfeeaf9ba060510f30506608b1408786c5cb793ef946920e77cf7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-267-f2206100/soll-pr-267-linux-x64"
      sha256 "0cb992514ab6c41f7615fc368941e640f113e921ff404612f8b33ff5c9d4e56c"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-267"
  end

  def caveats
    <<~EOS
      Experimental build from PR #267.
      Do not use in production. The binary is installed as
      `soll-pr-267` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-267", "--help"
  end
end
