class SollPr141 < Formula
  desc "Soll preview build (PR #141)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.141.170a9019"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-141-170a9019/soll-pr-141-macos-arm64"
    sha256 "f02b9945e2c7e2c3e7535ec050627e6eb7c49470cbbdc1d3c0fa82f93ee1f08f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-141-170a9019/soll-pr-141-linux-arm64"
      sha256 "7146a2daaf8d0dc67bcc2f38b6fa2082ac5abd55060f9e0f7ef255f90e0d25e5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-141-170a9019/soll-pr-141-linux-x64"
      sha256 "e94f64bdbd60471f6bfba78ed18ae27fe54b3a5930092b4e71387fa31217d20c"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-141"
  end

  def caveats
    <<~EOS
      Experimental build from PR #141.
      Do not use in production. The binary is installed as
      `soll-pr-141` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-141", "--help"
  end
end
