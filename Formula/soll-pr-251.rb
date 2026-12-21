class SollPr251 < Formula
  desc "Soll preview build (PR #251)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.251.ae12f06a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-251-ae12f06a/soll-pr-251-macos-arm64"
    sha256 "929ddafa70b14e5cdf29a7d2fa3844d42c487452cef98d69c2c52350afe89c8f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-251-ae12f06a/soll-pr-251-linux-arm64"
      sha256 "41831793b74e4832c8035a97e625793de68125436ea37747c9469f1c3c8de5dc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-251-ae12f06a/soll-pr-251-linux-x64"
      sha256 "59eecfbb0c8139c8069fa5794dd7863ef8da72761d8df11a1cd61b465f9063e6"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-251"
  end

  def caveats
    <<~EOS
      Experimental build from PR #251.
      Do not use in production. The binary is installed as
      `soll-pr-251` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-251", "--help"
  end
end
