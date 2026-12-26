class SollPr310 < Formula
  desc "Soll preview build (PR #310)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.310.bc70c1c8"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-310-bc70c1c8/soll-pr-310-macos-arm64"
    sha256 "f7febf29ebf9ac7d9dda7590d4e9573107d6332cbabe409d1ad07bee6deb2b6a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-310-bc70c1c8/soll-pr-310-linux-arm64"
      sha256 "35496b1fbdb3ab140917ffa19e15d8f8d852001717055b617f32ca4c4333a65f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-310-bc70c1c8/soll-pr-310-linux-x64"
      sha256 "bc345f21c8dd18f709f79249fb9689d3a0c3783ea166522843f1056a09e1e16e"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-310"
  end

  def caveats
    <<~EOS
      Experimental build from PR #310.
      Do not use in production. The binary is installed as
      `soll-pr-310` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-310", "--help"
  end
end
