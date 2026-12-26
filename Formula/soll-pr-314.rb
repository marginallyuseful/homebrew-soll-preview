class SollPr314 < Formula
  desc "Soll preview build (PR #314)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.314.e9ccf76f"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-314-e9ccf76f/soll-pr-314-macos-arm64"
    sha256 "45a1e21789eeb11613328b170179950c96d56090d1e5c139f3e93a1ab31e6dd3"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-314-e9ccf76f/soll-pr-314-linux-arm64"
      sha256 "2f077ad3191076e0a5e1fca01be9309a459918c5760c25db3e1817e2fce0a745"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-314-e9ccf76f/soll-pr-314-linux-x64"
      sha256 "38fc792ff1beccc0b5a9191361be2d10a3ea0f221aac46d2a065f371a681ab92"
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
