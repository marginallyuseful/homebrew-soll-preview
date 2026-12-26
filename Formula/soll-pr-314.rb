class SollPr314 < Formula
  desc "Soll preview build (PR #314)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.314.5ad6a2a0"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-314-5ad6a2a0/soll-pr-314-macos-arm64"
    sha256 "17fc88ea128664eaed9ca7b7c25fc4fb253506952f1490a56b6dc7239a03241f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-314-5ad6a2a0/soll-pr-314-linux-arm64"
      sha256 "d701cd506982ce0b54af32c2fdad876415a8314f12c8cfc31691746dce1144c5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-314-5ad6a2a0/soll-pr-314-linux-x64"
      sha256 "4c17066fa332487091dae6b74afb93606b9110706e9a861e022737662e34e38c"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-314"
  end

  def caveats
    <<~EOS
      Experimental build from PR #314.
      Do not use in production. The binary is installed as
      `soll-pr-314` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-314", "--help"
  end
end
