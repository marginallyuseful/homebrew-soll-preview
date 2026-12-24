class SollPr260 < Formula
  desc "Soll preview build (PR #260)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.260.61191efb"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-260-61191efb/soll-pr-260-macos-arm64"
    sha256 "1f06c0d7ca3d0e180ade29d844af1fcd2d383b6aa7945f657826bf28ae328711"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-260-61191efb/soll-pr-260-linux-arm64"
      sha256 "14215f51c9dd1fbd3bda983556288e05ef2b6db04c2e3efe69d82753efa001dd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-260-61191efb/soll-pr-260-linux-x64"
      sha256 "5565dc48ceb776411ee47fc39d8b4c369a135bb298a6e10ce3989810619d7a6e"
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
