class SollPr179 < Formula
  desc "Soll preview build (PR #179)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.179.b5dc8b5e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-179-b5dc8b5e/soll-pr-179-macos-arm64"
    sha256 "a03a05fe835c2b4ec0cbd661c94737681cd7263d4604908629638568039972e5"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-179-b5dc8b5e/soll-pr-179-linux-arm64"
      sha256 "75cedece50b9c18bca889b93caed1857de8ecc1c9b2775ad76681e33d14372bb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-179-b5dc8b5e/soll-pr-179-linux-x64"
      sha256 "57f91a7c0cf423d8bb88e346e9860c5ff3fcabc462f924a5f28b652fdc1b097e"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-179"
  end

  def caveats
    <<~EOS
      Experimental build from PR #179.
      Do not use in production. The binary is installed as
      `soll-pr-179` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-179", "--help"
  end
end
