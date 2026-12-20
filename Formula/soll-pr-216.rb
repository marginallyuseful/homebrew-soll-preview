class SollPr216 < Formula
  desc "Soll preview build (PR #216)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.216.71a07726"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-216-71a07726/soll-pr-216-macos-arm64"
    sha256 "bf3d888e3089790754edaf8c55d42ce8ff058bf3e2c8d0a7eaf5d206b120dffd"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-216-71a07726/soll-pr-216-linux-arm64"
      sha256 "23f38e741e78ea8d314a6fb4b6fb354834fa2790717b09266534f9724e28ca53"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-216-71a07726/soll-pr-216-linux-x64"
      sha256 "20da64782214b059aee7376f6622e163a618e0e24147833bff85e63af603b7dd"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-216"
  end

  def caveats
    <<~EOS
      Experimental build from PR #216.
      Do not use in production. The binary is installed as
      `soll-pr-216` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-216", "--help"
  end
end
