class SollPr222 < Formula
  desc "Soll preview build (PR #222)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.222.71020f77"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-222-71020f77/soll-pr-222-macos-arm64"
    sha256 "b320425e0c96ca1d4fa40c0b5321c704f75786fa86d93f3cc4d5b75ca45f342b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-222-71020f77/soll-pr-222-linux-arm64"
      sha256 "11d76c325ca20dbbc2cf3323787759782c72ce09458fc6418cb75a9722032083"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-222-71020f77/soll-pr-222-linux-x64"
      sha256 "2d13c254760a879b9b70c5317079bf307e7517947b449a5803ab08720a6fe3e9"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-222"
  end

  def caveats
    <<~EOS
      Experimental build from PR #222.
      Do not use in production. The binary is installed as
      `soll-pr-222` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-222", "--help"
  end
end
