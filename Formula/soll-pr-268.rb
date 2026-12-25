class SollPr268 < Formula
  desc "Soll preview build (PR #268)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.268.8c7569f8"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-268-8c7569f8/soll-pr-268-macos-arm64"
    sha256 "d2f8b70e0aa4670de8cee0cebac3091ab74e3f0ad78d37b5f8ef670ead40154e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-268-8c7569f8/soll-pr-268-linux-arm64"
      sha256 "ea88d2e37834dadb3f2a51181d00ad3dc3213fa8bd3aea74caae43aafd5052fa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-268-8c7569f8/soll-pr-268-linux-x64"
      sha256 "8554808246d78cc5d2b9bd89b9346c0923840fb280cf3947d1bd5af68a996d15"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-268"
  end

  def caveats
    <<~EOS
      Experimental build from PR #268.
      Do not use in production. The binary is installed as
      `soll-pr-268` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-268", "--help"
  end
end
