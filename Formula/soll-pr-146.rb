class SollPr146 < Formula
  desc "Soll preview build (PR #146)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.146.2a4302b1"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-146-2a4302b1/soll-pr-146-macos-arm64"
    sha256 "6ec2e35f0f3d857f704e28591136b55d1cffdeeb661081ae526d3b5ea1e7d641"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-146-2a4302b1/soll-pr-146-linux-arm64"
      sha256 "d6df5fdf8f64f7af9afdfaffea03eded5f9f5e3b58e87389c77fde369d09474c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-146-2a4302b1/soll-pr-146-linux-x64"
      sha256 "0370935b8abff713e3875ad985224a688c74f7d7c91dba19dd0fdbadc4000361"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-146"
  end

  def caveats
    <<~EOS
      Experimental build from PR #146.
      Do not use in production. The binary is installed as
      `soll-pr-146` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-146", "--help"
  end
end
