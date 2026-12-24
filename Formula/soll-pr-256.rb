class SollPr256 < Formula
  desc "Soll preview build (PR #256)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.256.efc74bdf"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-256-efc74bdf/soll-pr-256-macos-arm64"
    sha256 "56fb9937317d88c103b5e0d74a629796e3d72d52b6b368d221f7b7d43ef80de0"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-256-efc74bdf/soll-pr-256-linux-arm64"
      sha256 "98c9d274a87d066401f970686dc20bad41318e913a98ec82cc903861eac23fed"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-256-efc74bdf/soll-pr-256-linux-x64"
      sha256 "50a2fd4432b102446829be9ca7f00b2997eb5db6d2b3f558f1a79d8d62ff7250"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-256"
  end

  def caveats
    <<~EOS
      Experimental build from PR #256.
      Do not use in production. The binary is installed as
      `soll-pr-256` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-256", "--help"
  end
end
