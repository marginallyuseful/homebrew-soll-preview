class SollPr304 < Formula
  desc "Soll preview build (PR #304)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.304.b8a8deef"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-304-b8a8deef/soll-pr-304-macos-arm64"
    sha256 "7a28d4d2993ab341e786dd44a87ad9c30c8c59d3c18544da5679a9a3975498cb"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-304-b8a8deef/soll-pr-304-linux-arm64"
      sha256 "54bb98f0ae24ad9df02eff931d976b01da15ad60de7ede2ced0509c569fe2180"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-304-b8a8deef/soll-pr-304-linux-x64"
      sha256 "6b7aab5af641cc0de5d60efff39c9e3d706ab8b89d5c75bc9fcf5504dee63c33"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-304"
  end

  def caveats
    <<~EOS
      Experimental build from PR #304.
      Do not use in production. The binary is installed as
      `soll-pr-304` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-304", "--help"
  end
end
