class SollPr168 < Formula
  desc "Soll preview build (PR #168)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.168.3e833fa8"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-168-3e833fa8/soll-pr-168-macos-arm64"
    sha256 "a8ef9698bed2f9d4d2136284f34c32cbcc08fc2a673d12b14d02fad4670a7f32"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-168-3e833fa8/soll-pr-168-linux-arm64"
      sha256 "21bf02c60f4fe4bcba97e49e01ba68e3d4d6ec960b97a2b97f0668dc14e8c996"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-168-3e833fa8/soll-pr-168-linux-x64"
      sha256 "9627dd8db9f57e399338ea805ed3a141df297c0d10bf6101a5abea252d604710"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-168"
  end

  def caveats
    <<~EOS
      Experimental build from PR #168.
      Do not use in production. The binary is installed as
      `soll-pr-168` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-168", "--help"
  end
end
