class SollPr216 < Formula
  desc "Soll preview build (PR #216)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.216.b0d47cda"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-216-b0d47cda/soll-pr-216-macos-arm64"
    sha256 "3a49ac3291ef54c554ad74dd72c7b883c7a59537b69a974c7e6bbe1cd2f726bc"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-216-b0d47cda/soll-pr-216-linux-arm64"
      sha256 "872ff8e6d428a19a70ab4c09a488d75741b77da67b02a7e467ccf46b93f16489"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-216-b0d47cda/soll-pr-216-linux-x64"
      sha256 "ebcc3daf6f458846579df23bff1385648528f06c58c1b6a78fa11b665259774e"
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
