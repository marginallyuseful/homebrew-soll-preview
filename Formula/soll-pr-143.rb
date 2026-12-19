class SollPr143 < Formula
  desc "Soll preview build (PR #143)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.143.68916108"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-68916108/soll-pr-143-macos-arm64"
    sha256 "f1fa44f2261072f390c72bc30e9270bf0d21575cbbf125cc3bd7f84c9455dcb5"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-68916108/soll-pr-143-linux-arm64"
      sha256 "5f1baab05ccba4ed5c55451e629ebea4674bc4285be0c3e23b5b5ac31fcf9ea2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-68916108/soll-pr-143-linux-x64"
      sha256 "15b949ad542b97b121ed93e6830d81162401286617b80e9ba91e09e6f7738280"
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
