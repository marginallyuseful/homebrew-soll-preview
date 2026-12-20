class SollPr229 < Formula
  desc "Soll preview build (PR #229)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.229.98623819"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-229-98623819/soll-pr-229-macos-arm64"
    sha256 "7e8428636163bd8263f2b803078457677d6e15ed06f472630979f5aa2645fc7f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-229-98623819/soll-pr-229-linux-arm64"
      sha256 "d52c15db036425b59a490d7e2c83c19e5a2268574036de96d1a382e1dd3e3fe7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-229-98623819/soll-pr-229-linux-x64"
      sha256 "5f4a371f06097e3586e84e4ad165c29fb795f9ddaee7a945530a1b9b61a4e73b"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-229"
  end

  def caveats
    <<~EOS
      Experimental build from PR #229.
      Do not use in production. The binary is installed as
      `soll-pr-229` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-229", "--help"
  end
end
