class SollPr314 < Formula
  desc "Soll preview build (PR #314)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.314.020ed1ee"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-314-020ed1ee/soll-pr-314-macos-arm64"
    sha256 "f97fb9560e0d3db6241e7a0c18edd97a1e84a3761de765141af9b67d41b7d794"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-314-020ed1ee/soll-pr-314-linux-arm64"
      sha256 "a4552a58d718e3a9bb06e9af738687cad5f80478c6ba80c6dda43b1d9f3532c1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-314-020ed1ee/soll-pr-314-linux-x64"
      sha256 "404d93a52279ac9bca82e00da634747376279ff802f42ee4b772288eaaf010ab"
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
