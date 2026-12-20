class SollPr201 < Formula
  desc "Soll preview build (PR #201)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.201.ea80ed90"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-201-ea80ed90/soll-pr-201-macos-arm64"
    sha256 "37c93a8e4685cfd855a41446099c4960978f8ea42224d9f9c6435d085a5aa91a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-201-ea80ed90/soll-pr-201-linux-arm64"
      sha256 "301161b5edbf89fca49876d485c30cd791801a7fd2da1e9a41d0e22066364b37"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-201-ea80ed90/soll-pr-201-linux-x64"
      sha256 "8bbca3051a953c6b0cd4d2ed445710d6572b934a2843fcb3d7d68eb7e0bd3751"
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
