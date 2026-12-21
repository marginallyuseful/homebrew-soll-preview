class SollPr238 < Formula
  desc "Soll preview build (PR #238)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.238.d38ccb6f"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-238-d38ccb6f/soll-pr-238-macos-arm64"
    sha256 "a555f82c13ab226fdd427eb2c4c81071447927c3fda296f2e5f1bea7851b85c1"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-238-d38ccb6f/soll-pr-238-linux-arm64"
      sha256 "717cf5f6be74ca08e9059361e30e704cb3230a78f405cf468cb9fee01817b092"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-238-d38ccb6f/soll-pr-238-linux-x64"
      sha256 "423d1193af818aff5d766f30f9553e78ce17f035470b0296e46a85be8efd81cd"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-238"
  end

  def caveats
    <<~EOS
      Experimental build from PR #238.
      Do not use in production. The binary is installed as
      `soll-pr-238` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-238", "--help"
  end
end
