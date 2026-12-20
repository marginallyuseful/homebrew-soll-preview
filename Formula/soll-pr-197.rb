class SollPr197 < Formula
  desc "Soll preview build (PR #197)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.197.3c5fbfa2"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-197-3c5fbfa2/soll-pr-197-macos-arm64"
    sha256 "04edcb33bc04e25bf7d556710be6cdf66f8dfcd8f9539194ca40ca08d17ea3ab"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-197-3c5fbfa2/soll-pr-197-linux-arm64"
      sha256 "3ba2722b85757cbd02192382c7ce015ee1dfb5630a07fd04996b60467e421377"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-197-3c5fbfa2/soll-pr-197-linux-x64"
      sha256 "45b51387751717c2161820df6d36a176e6d46ec55d368729b222d33e292814c3"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-197"
  end

  def caveats
    <<~EOS
      Experimental build from PR #197.
      Do not use in production. The binary is installed as
      `soll-pr-197` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-197", "--help"
  end
end
