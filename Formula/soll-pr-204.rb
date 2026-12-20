class SollPr204 < Formula
  desc "Soll preview build (PR #204)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.204.6603a288"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-204-6603a288/soll-pr-204-macos-arm64"
    sha256 "9f8c4015f832aa44f1e761174acebd3b56a93c697187fe7915561721155f9f45"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-204-6603a288/soll-pr-204-linux-arm64"
      sha256 "25a71a0547ce96a7dae1c8938b64524365787d258b1cfe31e6d6b736b2e28a12"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-204-6603a288/soll-pr-204-linux-x64"
      sha256 "395c606ef6ffe05bb068b186784d0a581aa53a2ef4cc077882e0011651c8c51b"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-204"
  end

  def caveats
    <<~EOS
      Experimental build from PR #204.
      Do not use in production. The binary is installed as
      `soll-pr-204` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-204", "--help"
  end
end
