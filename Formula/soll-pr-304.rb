class SollPr304 < Formula
  desc "Soll preview build (PR #304)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.304.0ab2ef3a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-304-0ab2ef3a/soll-pr-304-macos-arm64"
    sha256 "acd7a96dc192ba3c7aa2d4d1463da91e0e6e3df2375ce1c473003fb03d11a001"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-304-0ab2ef3a/soll-pr-304-linux-arm64"
      sha256 "b6ace140577d54e9430047949a76591f893a4a1f2f65430f6ffb0b6d3ff78ca7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-304-0ab2ef3a/soll-pr-304-linux-x64"
      sha256 "adce1f9864f41c72f48a7b580f649a88d483a03d39de15553ba689b5f1b11236"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-304"
  end

  def caveats
    <<~EOS
      Experimental build from PR #304.
      Do not use in production. The binary is installed as
      `soll-pr-304` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-304", "--help"
  end
end
