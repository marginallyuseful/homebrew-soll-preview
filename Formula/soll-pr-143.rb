class SollPr143 < Formula
  desc "Soll preview build (PR #143)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.143.b76a636c"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-b76a636c/soll-pr-143-macos-arm64"
    sha256 "6cdd66180ea29000b9d90e512cbb4e255d53b21ed1b1b3efce792ad882785d0c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-b76a636c/soll-pr-143-linux-arm64"
      sha256 "827b6076dbec00063ca4327322c64b9727e783c262dbe8e0e518d40fed7fc3a2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-b76a636c/soll-pr-143-linux-x64"
      sha256 "454e436df83cd915324360040bb7b9e41eba579e7b66ec473fd0aeca57620a35"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-143"
  end

  def caveats
    <<~EOS
      Experimental build from PR #143.
      Do not use in production. The binary is installed as
      `soll-pr-143` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-143", "--help"
  end
end
