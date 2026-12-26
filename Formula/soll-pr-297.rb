class SollPr297 < Formula
  desc "Soll preview build (PR #297)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.297.f6fc97b9"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-297-f6fc97b9/soll-pr-297-macos-arm64"
    sha256 "600289bea358048b6df471d908caffef60fd1029b09f04bd89bcc0dd90609dac"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-297-f6fc97b9/soll-pr-297-linux-arm64"
      sha256 "51058179520958fb48553151b879ec8e538788794ef99c39efc2243f7a6ad595"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-297-f6fc97b9/soll-pr-297-linux-x64"
      sha256 "64e28e34f9e6c0093de17dbd606057f8125ecb7d2ef5000315b7081c2653b63e"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-297"
  end

  def caveats
    <<~EOS
      Experimental build from PR #297.
      Do not use in production. The binary is installed as
      `soll-pr-297` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-297", "--help"
  end
end
