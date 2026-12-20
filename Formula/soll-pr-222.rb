class SollPr222 < Formula
  desc "Soll preview build (PR #222)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.222.d02ae884"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-222-d02ae884/soll-pr-222-macos-arm64"
    sha256 "0872e0b97963700f5f8038b9f08fa2ca7454a09b2733ce45a7dde59d0a0993c6"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-222-d02ae884/soll-pr-222-linux-arm64"
      sha256 "77aa7257fc691c59bc455c8be7153fd240a1edfa36cedd338e0c507441d48aea"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-222-d02ae884/soll-pr-222-linux-x64"
      sha256 "20d88836036fddcf18612bdba1478b71d29fa163ed9cc040646faa8958492412"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-222"
  end

  def caveats
    <<~EOS
      Experimental build from PR #222.
      Do not use in production. The binary is installed as
      `soll-pr-222` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-222", "--help"
  end
end
