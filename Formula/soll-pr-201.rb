class SollPr201 < Formula
  desc "Soll preview build (PR #201)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.201.8b3d28d5"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-201-8b3d28d5/soll-pr-201-macos-arm64"
    sha256 "d6c24f4e7126f02288e2cd11a6f0c3ad0224ce121e4111cc7c509d7c982fb435"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-201-8b3d28d5/soll-pr-201-linux-arm64"
      sha256 "82c867808d3164a33f9553fd9f4c5816f7350362a6b3ea139c8087683d9df4ca"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-201-8b3d28d5/soll-pr-201-linux-x64"
      sha256 "816c57bad7b75f245f7c3dd0e1451ffb211ded7bad548e32874904ccbf0cf27b"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-201"
  end

  def caveats
    <<~EOS
      Experimental build from PR #201.
      Do not use in production. The binary is installed as
      `soll-pr-201` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-201", "--help"
  end
end
