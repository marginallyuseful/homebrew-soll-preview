class SollPr324 < Formula
  desc "Soll preview build (PR #324)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.324.54cf2c98"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-324-54cf2c98/soll-pr-324-macos-arm64"
    sha256 "ed1c3227422090d1d785325199d566637c1a74339611a48717066d2520dc9876"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-324-54cf2c98/soll-pr-324-linux-arm64"
      sha256 "474412e1ed2f79847f34468a2a2856983d37018f27665f098d2ce8d3ae1dc112"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-324-54cf2c98/soll-pr-324-linux-x64"
      sha256 "71385cfcd2155cd7f57f6b94caa0c8964d188ace54ceb724679c60c0d4fe6160"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-324"
  end

  def caveats
    <<~EOS
      Experimental build from PR #324.
      Do not use in production. The binary is installed as
      `soll-pr-324` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-324", "--help"
  end
end
