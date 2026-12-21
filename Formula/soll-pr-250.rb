class SollPr250 < Formula
  desc "Soll preview build (PR #250)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.250.deed6687"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-250-deed6687/soll-pr-250-macos-arm64"
    sha256 "d43858ba04648fa94870e63f385693c9399217935bb2a1957de77b5e73f9b767"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-250-deed6687/soll-pr-250-linux-arm64"
      sha256 "73539b45dc4ae3c42718a3cc3b92d8ffd1a6c983260991be50a3dc8a147f5cd6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-250-deed6687/soll-pr-250-linux-x64"
      sha256 "687b567c141faecdf48167071f43547557e472964d2262a7af0dc2b1e7a44307"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-250"
  end

  def caveats
    <<~EOS
      Experimental build from PR #250.
      Do not use in production. The binary is installed as
      `soll-pr-250` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-250", "--help"
  end
end
