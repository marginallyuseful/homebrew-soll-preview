class SollPr255 < Formula
  desc "Soll preview build (PR #255)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.255.369b56f2"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-369b56f2/soll-pr-255-macos-arm64"
    sha256 "fa8ab59e4d412994525c111dbebcedf13f5f9e90af41925d303a58b59dced504"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-369b56f2/soll-pr-255-linux-arm64"
      sha256 "a11a06026b9947d2a4f32785e73f8342e3fd9fccd2c96c2f21f1dc4a96dc5f55"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-255-369b56f2/soll-pr-255-linux-x64"
      sha256 "0f3d6b0f4c4c3d8e11c4ec32013766be318a52962502383b9f69d2f19a1e1304"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-255"
  end

  def caveats
    <<~EOS
      Experimental build from PR #255.
      Do not use in production. The binary is installed as
      `soll-pr-255` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-255", "--help"
  end
end
