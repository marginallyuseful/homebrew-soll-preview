class SollPr290 < Formula
  desc "Soll preview build (PR #290)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.290.a14f1889"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-290-a14f1889/soll-pr-290-macos-arm64"
    sha256 "15e33fba49db0d1cf7caa83290937faaacbc3e1f55ac3f93ef3cd9048479f317"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-290-a14f1889/soll-pr-290-linux-arm64"
      sha256 "96535a9e8d19e0413b4f73bd8144420bbdc49634ebd8c835144837909d3948fc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-290-a14f1889/soll-pr-290-linux-x64"
      sha256 "e9935d0755aa8a7a01edc6930b023e80d354ccafef31092da80cea8ddb53dca3"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-290"
  end

  def caveats
    <<~EOS
      Experimental build from PR #290.
      Do not use in production. The binary is installed as
      `soll-pr-290` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-290", "--help"
  end
end
