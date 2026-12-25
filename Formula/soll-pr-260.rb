class SollPr260 < Formula
  desc "Soll preview build (PR #260)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.260.fda58413"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-260-fda58413/soll-pr-260-macos-arm64"
    sha256 "972bceae4b88e82a16c1757dccb4ac72ceddab2d8b4279dcdf965e9accce6353"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-260-fda58413/soll-pr-260-linux-arm64"
      sha256 "ed083e476e39083405fdad75bf66cd05a95083bc13a443175ea409dc65fe2440"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-260-fda58413/soll-pr-260-linux-x64"
      sha256 "e8f4e8fb87b374958d978ae0d1e3c4591ec7bbf430d1a631a3ae17a58388bb62"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-260"
  end

  def caveats
    <<~EOS
      Experimental build from PR #260.
      Do not use in production. The binary is installed as
      `soll-pr-260` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-260", "--help"
  end
end
