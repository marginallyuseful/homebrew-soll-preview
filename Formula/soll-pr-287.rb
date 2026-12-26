class SollPr287 < Formula
  desc "Soll preview build (PR #287)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.287.1dba228c"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-287-1dba228c/soll-pr-287-macos-arm64"
    sha256 "0fe303335227a018a640d154ac6f23863d5df0c61fb49e696b7dd7030fb5d334"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-287-1dba228c/soll-pr-287-linux-arm64"
      sha256 "59952bff21ab5bca62b37d05f114dfdee3a3e448997ad208e387c82575ca2973"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-287-1dba228c/soll-pr-287-linux-x64"
      sha256 "eefa55e4e00f061a29ca52b14b41df611813417c6e84580286fd568e501eea00"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-287"
  end

  def caveats
    <<~EOS
      Experimental build from PR #287.
      Do not use in production. The binary is installed as
      `soll-pr-287` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-287", "--help"
  end
end
