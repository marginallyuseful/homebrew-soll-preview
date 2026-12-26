class SollPr307 < Formula
  desc "Soll preview build (PR #307)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.307.08fb223d"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-307-08fb223d/soll-pr-307-macos-arm64"
    sha256 "7fded03fc07016a6cd038d8ab660b102301d2562abfe44da2c5b72d316d642ad"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-307-08fb223d/soll-pr-307-linux-arm64"
      sha256 "b6e98fb3ef5efa94c87acb10e8e46873195eebad11d7123e07b418cba986d557"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-307-08fb223d/soll-pr-307-linux-x64"
      sha256 "7ee547f539801ac0da1ac367292f1940d3cf240d25cdb3fb84d21be5bc8a7e9b"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-307"
  end

  def caveats
    <<~EOS
      Experimental build from PR #307.
      Do not use in production. The binary is installed as
      `soll-pr-307` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-307", "--help"
  end
end
