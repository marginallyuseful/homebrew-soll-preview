class SollPr273 < Formula
  desc "Soll preview build (PR #273)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.273.e65a9390"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-273-e65a9390/soll-pr-273-macos-arm64"
    sha256 "c3cbdb1e9cb85bf9a5127b48a95fcf536f684f682c377f396b85ed9934aefeef"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-273-e65a9390/soll-pr-273-linux-arm64"
      sha256 "6938003f28afbd961fb9ed5459de586d63945840ae616abf6b5a5d3891a3c927"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-273-e65a9390/soll-pr-273-linux-x64"
      sha256 "3d90fe9fe843327afa01d6b7d69924a213db1b785a30e166b10f8706a030182a"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-273"
  end

  def caveats
    <<~EOS
      Experimental build from PR #273.
      Do not use in production. The binary is installed as
      `soll-pr-273` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-273", "--help"
  end
end
