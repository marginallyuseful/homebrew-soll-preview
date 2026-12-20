class SollPr216 < Formula
  desc "Soll preview build (PR #216)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.216.036c6b9e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-216-036c6b9e/soll-pr-216-macos-arm64"
    sha256 "5f82810b5403af949a6ea7c08839f89a368fcbe4511d9ac4438cd71fdce501b2"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-216-036c6b9e/soll-pr-216-linux-arm64"
      sha256 "93e016f12066fb2b3ca693b35a2322cf45390d8b78d35066b1356c581a7a7583"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-216-036c6b9e/soll-pr-216-linux-x64"
      sha256 "ba82399182ca4036bba518984f4d548d8be9ff54e583f6f457052207358280e5"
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
