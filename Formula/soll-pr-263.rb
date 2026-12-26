class SollPr263 < Formula
  desc "Soll preview build (PR #263)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.263.cd4f2f06"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-cd4f2f06/soll-pr-263-macos-arm64"
    sha256 "267001f91ed0d4c209b3ec4e366f92e632538b8b50202470c0aed7ea4c9b9c59"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-cd4f2f06/soll-pr-263-linux-arm64"
      sha256 "f3520e87edf511cf47a70225e99dc48c5f0f2eb688386367ae6e6132d6296954"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-cd4f2f06/soll-pr-263-linux-x64"
      sha256 "6462b73b0deb334be7356ea19e7bdbe9961c7b61376bb07a3893c04dc4aaac5d"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-263"
  end

  def caveats
    <<~EOS
      Experimental build from PR #263.
      Do not use in production. The binary is installed as
      `soll-pr-263` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-263", "--help"
  end
end
