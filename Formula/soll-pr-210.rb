class SollPr210 < Formula
  desc "Soll preview build (PR #210)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.210.af5ed5b6"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-210-af5ed5b6/soll-pr-210-macos-arm64"
    sha256 "4476923c839e7ff2dd873673c23c1ed8ffa4e2848b83991df4b1828c2cb5d1dd"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-210-af5ed5b6/soll-pr-210-linux-arm64"
      sha256 "43c794c58ff5d4cafc8c3f463387c9b303e876292248040695afb1dc9e6b4624"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-210-af5ed5b6/soll-pr-210-linux-x64"
      sha256 "dd3d5a5de254f0c5a8022eb42135196eb0899555f0541acd1de4af91f5bbd15d"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-210"
  end

  def caveats
    <<~EOS
      Experimental build from PR #210.
      Do not use in production. The binary is installed as
      `soll-pr-210` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-210", "--help"
  end
end
