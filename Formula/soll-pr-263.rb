class SollPr263 < Formula
  desc "Soll preview build (PR #263)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.263.df064c26"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-df064c26/soll-pr-263-macos-arm64"
    sha256 "d85393f871882a9a52d8a56720a3ce1753798d95f914656aefa0f60a32e3a1ae"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-df064c26/soll-pr-263-linux-arm64"
      sha256 "b19854c3b5845ba8a0810dc77610534f7c8c76b8e70a758cfc57f4fd1fbdb87a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-df064c26/soll-pr-263-linux-x64"
      sha256 "f8d804a0bdfb23db98fd38f4602bad6519f3c6e65d26736cc23010cf279d6a00"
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
