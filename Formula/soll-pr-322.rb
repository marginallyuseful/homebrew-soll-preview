class SollPr322 < Formula
  desc "Soll preview build (PR #322)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.322.df111ba1"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-322-df111ba1/soll-pr-322-macos-arm64"
    sha256 "0daa378bca3b854f366dec5f2ec99b6d14fe9561219392a8a3b95d5dd7fd246e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-322-df111ba1/soll-pr-322-linux-arm64"
      sha256 "df4b919b4d7459a4e542a635a89608cc9c499a9be620d98593ebd385c7206d63"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-322-df111ba1/soll-pr-322-linux-x64"
      sha256 "d76b221a82ca00d67dade844ddbc9bc568a1e11b8070f4ae905c5b3e1e95c659"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-322"
  end

  def caveats
    <<~EOS
      Experimental build from PR #322.
      Do not use in production. The binary is installed as
      `soll-pr-322` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-322", "--help"
  end
end
