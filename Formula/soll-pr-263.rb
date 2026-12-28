class SollPr263 < Formula
  desc "Soll preview build (PR #263)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.263.0459fd86"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-0459fd86/soll-pr-263-macos-arm64"
    sha256 "d4cf2a7f8db3cf3ae21b85d6179ef55d0776f4729d37ef7a882c156cdcba9c93"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-0459fd86/soll-pr-263-linux-arm64"
      sha256 "c481d622bce0646d01ee9523e1f706f1f80076b25f438e018138f9d8992a4898"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-0459fd86/soll-pr-263-linux-x64"
      sha256 "b6b77ada9eefb4d0ac869927bcbb40677d9d1632ec7498e4457482d5ff46e51a"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-263"
  end

  def caveats
    <<~EOS
      Experimental build from PR #263.
      Do not use in production. The binary is installed as
      `soll-pr-263` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-263", "--help"
  end
end
