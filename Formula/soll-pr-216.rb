class SollPr216 < Formula
  desc "Soll preview build (PR #216)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.216.3d7134bc"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-216-3d7134bc/soll-pr-216-macos-arm64"
    sha256 "0d13952d969fafd693132146b13583264cb5982ab423c4dd804866bfe2f20ef6"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-216-3d7134bc/soll-pr-216-linux-arm64"
      sha256 "ee371e62f485498abfbef3410945e71e619b317c25574210977129e4d58fe6e8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-216-3d7134bc/soll-pr-216-linux-x64"
      sha256 "699ad8c37179b1eb8d7d6544924e30a135accccadfcd2a5c2673b7d4c2bcd212"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-216"
  end

  def caveats
    <<~EOS
      Experimental build from PR #216.
      Do not use in production. The binary is installed as
      `soll-pr-216` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-216", "--help"
  end
end
