class SollPr261 < Formula
  desc "Soll preview build (PR #261)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.261.2ec9122f"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-261-2ec9122f/soll-pr-261-macos-arm64"
    sha256 "17781df2cd9ca73a466cecb94d92e2761e24d746a5cdfc43e8ddc985a40aa92f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-261-2ec9122f/soll-pr-261-linux-arm64"
      sha256 "969408eb54414dc52fe91f85700dfa654fa547431833298b15900e063b5d45fc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-261-2ec9122f/soll-pr-261-linux-x64"
      sha256 "29badd882a5cd49bb1cd6fb7e23b6b15d30c10e2cffd97ce1dad4bb8b57b694b"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-261"
  end

  def caveats
    <<~EOS
      Experimental build from PR #261.
      Do not use in production. The binary is installed as
      `soll-pr-261` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-261", "--help"
  end
end
