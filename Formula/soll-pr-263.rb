class SollPr263 < Formula
  desc "Soll preview build (PR #263)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.263.3e2cc0a4"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-3e2cc0a4/soll-pr-263-macos-arm64"
    sha256 "a5776aa2065cb31b974086496a8de3ff8976bf34bc919622209f059eb40e4ee5"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-3e2cc0a4/soll-pr-263-linux-arm64"
      sha256 "953d8b91c272c984a7561ecb5bc88bfd312f3b61e23be7e7afca11e7f45c8282"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-3e2cc0a4/soll-pr-263-linux-x64"
      sha256 "24786edc2bebabd7231cc3ad84cf6f7f8367444383a672194c0f3d9921c9e756"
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
