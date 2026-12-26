class SollPr296 < Formula
  desc "Soll preview build (PR #296)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.296.3986d151"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-296-3986d151/soll-pr-296-macos-arm64"
    sha256 "ab8e5d232ec89683479d1864a2e52e1dcf4e430aa73e5eb1d70311406455d36a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-296-3986d151/soll-pr-296-linux-arm64"
      sha256 "9eea47d747455b150ffaa044c61420a2247ae07f262ef9f1bcc594997c56b397"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-296-3986d151/soll-pr-296-linux-x64"
      sha256 "6a4cf25b75e00ddd01a456e515b42c58d1ce84747cf4356ee672fb5a0ca9825d"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-296"
  end

  def caveats
    <<~EOS
      Experimental build from PR #296.
      Do not use in production. The binary is installed as
      `soll-pr-296` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-296", "--help"
  end
end
