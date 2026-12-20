class SollPr201 < Formula
  desc "Soll preview build (PR #201)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.201.17d44b4e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-201-17d44b4e/soll-pr-201-macos-arm64"
    sha256 "ed8126f0f68de5f6eb1398d260a01c6425e2a7651f6b7064a19517c4c9ea6c0f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-201-17d44b4e/soll-pr-201-linux-arm64"
      sha256 "8fb126ed3326677b4074446e6d166e83492fe6c26d7cfd77b4b945a1ba8bbd6a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-201-17d44b4e/soll-pr-201-linux-x64"
      sha256 "416f2cda26c12e1c2158743ab49ed566e0d1c62aeab13857f6dfc17c21ca4eda"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-201"
  end

  def caveats
    <<~EOS
      Experimental build from PR #201.
      Do not use in production. The binary is installed as
      `soll-pr-201` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-201", "--help"
  end
end
