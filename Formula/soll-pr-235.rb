class SollPr235 < Formula
  desc "Soll preview build (PR #235)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.235.be785fa5"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-235-be785fa5/soll-pr-235-macos-arm64"
    sha256 "8806b210e0aa464a3f2439f79850a7cf744f61b0075273bf5eb1ab0ca0bd2fd2"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-235-be785fa5/soll-pr-235-linux-arm64"
      sha256 "8694a04b1639219ebd104af3237a9b35440e86f2e00d6758b7b9120749129613"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-235-be785fa5/soll-pr-235-linux-x64"
      sha256 "277293f9b279061fb34a73ea4d7a05b46ae4bd96c988e52d9875b679f793cbd2"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-235"
  end

  def caveats
    <<~EOS
      Experimental build from PR #235.
      Do not use in production. The binary is installed as
      `soll-pr-235` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-235", "--help"
  end
end
