class SollPr265 < Formula
  desc "Soll preview build (PR #265)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.265.52daa55e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-265-52daa55e/soll-pr-265-macos-arm64"
    sha256 "c173253d158b7e2e5cc687c22bd649890d87c8497fefda3b4fb9d71234e88526"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-265-52daa55e/soll-pr-265-linux-arm64"
      sha256 "dbbf0e7be0b40e97a4f4a08c61fe0b774d5108a33d458e63aeee81d60d289c9d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-265-52daa55e/soll-pr-265-linux-x64"
      sha256 "07e19228168328468bdd47f24de0ee801576dd6317a82c6d414fc5f7a8cc53cb"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-265"
  end

  def caveats
    <<~EOS
      Experimental build from PR #265.
      Do not use in production. The binary is installed as
      `soll-pr-265` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-265", "--help"
  end
end
