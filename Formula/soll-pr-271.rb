class SollPr271 < Formula
  desc "Soll preview build (PR #271)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.271.30d502d5"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-271-30d502d5/soll-pr-271-macos-arm64"
    sha256 "fa0a85186988d1425895f3b6dc710b29058601ae9f3f6f656a208b93835be58d"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-271-30d502d5/soll-pr-271-linux-arm64"
      sha256 "70545b90705731058dc3100e14acdd100495f7324c3568fc5a7386f49e1dcbec"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-271-30d502d5/soll-pr-271-linux-x64"
      sha256 "1355af75269946b2a28d04e8386c95c085e96494c0f4e87a4b9767c5ff467be6"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-271"
  end

  def caveats
    <<~EOS
      Experimental build from PR #271.
      Do not use in production. The binary is installed as
      `soll-pr-271` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-271", "--help"
  end
end
