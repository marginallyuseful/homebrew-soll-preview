class SollPr165 < Formula
  desc "Soll preview build (PR #165)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.165.46c3a259"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-165-46c3a259/soll-pr-165-macos-arm64"
    sha256 "a1492307cb73fe62632ead677d7c0d64316c085d8e5781a7f0e8bc1a27da69bf"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-165-46c3a259/soll-pr-165-linux-arm64"
      sha256 "b41b9700ee74d810459abc459d61b097f8397b46e2b7cec502f5eaa159a5d290"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-165-46c3a259/soll-pr-165-linux-x64"
      sha256 "54252d1a2b4aafeb6131056b3cac7bea52de22a7dcd364edf0686a980cbd5be7"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-165"
  end

  def caveats
    <<~EOS
      Experimental build from PR #165.
      Do not use in production. The binary is installed as
      `soll-pr-165` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-165", "--help"
  end
end
