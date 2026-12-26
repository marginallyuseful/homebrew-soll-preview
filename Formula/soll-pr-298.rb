class SollPr298 < Formula
  desc "Soll preview build (PR #298)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.298.d4df2369"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-298-d4df2369/soll-pr-298-macos-arm64"
    sha256 "0ce221dafac3024f8141812d7b9f7107cdda3974dee1db365cf67875976eae8e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-298-d4df2369/soll-pr-298-linux-arm64"
      sha256 "bfffea41ef6c3cf719074b5d71507cbc8eef5200a07165a021ad75bd82373fe3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-298-d4df2369/soll-pr-298-linux-x64"
      sha256 "370b6d3820c840740045af917bcae1a1f28bd79058b55e86090281e0b999bfd4"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-298"
  end

  def caveats
    <<~EOS
      Experimental build from PR #298.
      Do not use in production. The binary is installed as
      `soll-pr-298` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-298", "--help"
  end
end
