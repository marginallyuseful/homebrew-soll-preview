class SollPr147 < Formula
  desc "Soll preview build (PR #147)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.147.7d38cf05"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-7d38cf05/soll-pr-147-macos-arm64"
    sha256 "b67c9923834ec0bea8ff8594376ead5874809a3943d7369b6fb0079fd2e086cd"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-7d38cf05/soll-pr-147-linux-arm64"
      sha256 "2c6495efb910c1f0bc571672b11c7eb98221cec331187f4c46fd914f28ce8af4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-7d38cf05/soll-pr-147-linux-x64"
      sha256 "abae32a3e6e6cd5b8ef766b09b9dca3e9f45d439f8535af5827bd59fdb3cfaf0"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-147"
  end

  def caveats
    <<~EOS
      Experimental build from PR #147.
      Do not use in production. The binary is installed as
      `soll-pr-147` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-147", "--help"
  end
end
