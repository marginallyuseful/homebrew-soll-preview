class SollPr312 < Formula
  desc "Soll preview build (PR #312)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.312.b1a5ceb5"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-312-b1a5ceb5/soll-pr-312-macos-arm64"
    sha256 "1b5ef62ddcc536f7a5c3a92b31cb66c41e12369e3d7ad5cff567b33db1781bb3"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-312-b1a5ceb5/soll-pr-312-linux-arm64"
      sha256 "9e0013b15272bf670f225d82d57c920a97a50ff7785a87928623130929019c04"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-312-b1a5ceb5/soll-pr-312-linux-x64"
      sha256 "832d3d0dc4d33c78aaad4162a4d75baf7ea86849ae1b2dfaeb9e3a79fe29b0d8"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-312"
  end

  def caveats
    <<~EOS
      Experimental build from PR #312.
      Do not use in production. The binary is installed as
      `soll-pr-312` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-312", "--help"
  end
end
