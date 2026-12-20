class SollPr198 < Formula
  desc "Soll preview build (PR #198)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.198.7e83f77b"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-198-7e83f77b/soll-pr-198-macos-arm64"
    sha256 "78e8f78c96b3e62bde05fa7fbb1ce2b61c202191264b82e3e5105f6fafcdd6bb"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-198-7e83f77b/soll-pr-198-linux-arm64"
      sha256 "2c9ae30cfe7fdd2434b83c95fc8753756fa7744326f317241ae4cc80cf121c21"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-198-7e83f77b/soll-pr-198-linux-x64"
      sha256 "47df42ee3a6e8891ee2f998c819e095a6a227df204833d2e085437c482458388"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-198"
  end

  def caveats
    <<~EOS
      Experimental build from PR #198.
      Do not use in production. The binary is installed as
      `soll-pr-198` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-198", "--help"
  end
end
