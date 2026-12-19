class SollPr143 < Formula
  desc "Soll preview build (PR #143)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.143.3975e4c7"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-3975e4c7/soll-pr-143-macos-arm64"
    sha256 "1d15f4663424852c5578f5c05819f18443b7c4ef30bcf0af4c083d120cc07ad9"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-3975e4c7/soll-pr-143-linux-arm64"
      sha256 "fc9c9cdabe59c99f6695513f1c09097926a185f3cc85ba2b61a1f3a87e65eb00"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-3975e4c7/soll-pr-143-linux-x64"
      sha256 "213225c9f2e0c1c112fe1ec0e896db62558fa1c02f7fc7db3ad00492571d5825"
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
