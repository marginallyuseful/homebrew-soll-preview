class SollPr296 < Formula
  desc "Soll preview build (PR #296)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.296.3bb536dc"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-296-3bb536dc/soll-pr-296-macos-arm64"
    sha256 "81bae8a05271821ce3664736a5d7d2a183c1c229d8b3167d4e6fd687a4531eba"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-296-3bb536dc/soll-pr-296-linux-arm64"
      sha256 "db7b71e03c22768b7325abfb0a2cfc12fbd2644036fa412da41b440580e0b794"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-296-3bb536dc/soll-pr-296-linux-x64"
      sha256 "51a6449ae446ceb037c0014faeaf91eea3ab742157e1111aba445de12afc0218"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-296"
  end

  def caveats
    <<~EOS
      Experimental build from PR #296.
      Do not use in production. The binary is installed as
      `soll-pr-296` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-296", "--help"
  end
end
