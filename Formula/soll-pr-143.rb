class SollPr143 < Formula
  desc "Soll preview build (PR #143)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.143.b63c4253"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-b63c4253/soll-pr-143-macos-arm64"
    sha256 "e2be7b309768a1e0cccfe93e6a634e08ea7407994a70dda65d045fb0dbcfee31"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-b63c4253/soll-pr-143-linux-arm64"
      sha256 "2b0a79eb85b6ff0c51cb47842e1c4c6f1673fc152242c59b8110b24b8f783b12"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-b63c4253/soll-pr-143-linux-x64"
      sha256 "58e8d8e3decf7486c68aa61713bd99dfa7dc8ebf72cadaab54d615e1778a85fd"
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
