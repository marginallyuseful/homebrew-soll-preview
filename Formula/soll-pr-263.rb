class SollPr263 < Formula
  desc "Soll preview build (PR #263)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.263.160adb4a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-160adb4a/soll-pr-263-macos-arm64"
    sha256 "571b5c42af100000bdc6ccdd819207f797407340ebcdf2cd122dbb245544d28d"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-160adb4a/soll-pr-263-linux-arm64"
      sha256 "add3bec4a466ced99b0f985d57ca5923b118a09be2ae21a0217565fd870e2eaa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-160adb4a/soll-pr-263-linux-x64"
      sha256 "9c4c6ce2a27a163f70821d569c90ec15754e561a4f8bd3f8f4cebbfcaf77db5a"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-263"
  end

  def caveats
    <<~EOS
      Experimental build from PR #263.
      Do not use in production. The binary is installed as
      `soll-pr-263` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-263", "--help"
  end
end
