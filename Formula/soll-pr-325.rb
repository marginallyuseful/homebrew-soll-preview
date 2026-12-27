class SollPr325 < Formula
  desc "Soll preview build (PR #325)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.325.6cd88eb6"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-6cd88eb6/soll-pr-325-macos-arm64"
    sha256 "8e9778b1e02d55ba226d2aba614cab829bdc5711cc5287f0d440f94449b5c976"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-6cd88eb6/soll-pr-325-linux-arm64"
      sha256 "0093456091f2108d72ddeb5c770f7ab40bed2d96e0f7ad2bfe05ce1eab0bca61"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-6cd88eb6/soll-pr-325-linux-x64"
      sha256 "4dfb70e2d58529dc95fb7db024d2a83dcce7f32c207ca7b1b24d544f2eaf62ac"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-325"
  end

  def caveats
    <<~EOS
      Experimental build from PR #325.
      Do not use in production. The binary is installed as
      `soll-pr-325` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-325", "--help"
  end
end
