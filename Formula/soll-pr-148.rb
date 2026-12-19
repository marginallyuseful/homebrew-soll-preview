class SollPr148 < Formula
  desc "Soll preview build (PR #148)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.148.4de1f742"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-4de1f742/soll-pr-148-macos-arm64"
    sha256 "0be3569964a3ac1261a2106b0a4af74a908394f7c2909a9b7c02fdb3e34aa055"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-4de1f742/soll-pr-148-linux-arm64"
      sha256 "eb70051fed34d80655cda8b961b9163fd4455aaed66fd533146f89c11c47b984"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-148-4de1f742/soll-pr-148-linux-x64"
      sha256 "fc16a218025435b5e0f51d06b4f69c78af98ffe230c3a0253068f03f62ab5628"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-148"
  end

  def caveats
    <<~EOS
      Experimental build from PR #148.
      Do not use in production. The binary is installed as
      `soll-pr-148` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-148", "--help"
  end
end
