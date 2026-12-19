class SollPr143 < Formula
  desc "Soll preview build (PR #143)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.143.11599f9f"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-11599f9f/soll-pr-143-macos-arm64"
    sha256 "2e581b73e16669dd572ff45060e34e97a67bbd11762a35fca2ac6fb1f43b216f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-11599f9f/soll-pr-143-linux-arm64"
      sha256 "7ee7c1752ab6942ce41fa1598c5d7f7ee194afd1e533d2ff55af753e1ee962af"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-11599f9f/soll-pr-143-linux-x64"
      sha256 "25a04ee3656bf4467528452094196ccbd934390ac115f74bc952d0890dbc58eb"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-143"
  end

  def caveats
    <<~EOS
      Experimental build from PR #143.
      Do not use in production. The binary is installed as
      `soll-pr-143` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-143", "--help"
  end
end
