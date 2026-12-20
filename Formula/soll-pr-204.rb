class SollPr204 < Formula
  desc "Soll preview build (PR #204)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.204.e948b7c1"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-204-e948b7c1/soll-pr-204-macos-arm64"
    sha256 "d47c7512cf0ec107bb46c4dad1fb99b25f1ed8ff56006883010f0f617ec9776b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-204-e948b7c1/soll-pr-204-linux-arm64"
      sha256 "b02a7edf2fe5f021bfd9323d3314b59bc243038c89de2cb6174405cd7b348d09"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-204-e948b7c1/soll-pr-204-linux-x64"
      sha256 "5407b2854c080578f5bdd87fa6646566c1540a808a7b2ce44e6b8e490dab32b8"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-204"
  end

  def caveats
    <<~EOS
      Experimental build from PR #204.
      Do not use in production. The binary is installed as
      `soll-pr-204` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-204", "--help"
  end
end
