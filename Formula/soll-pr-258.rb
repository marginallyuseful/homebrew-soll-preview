class SollPr258 < Formula
  desc "Soll preview build (PR #258)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.258.60b520b7"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-258-60b520b7/soll-pr-258-macos-arm64"
    sha256 "34570f645662672c066dd3e0c489aa977007a875c50d6112975902a78641b713"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-258-60b520b7/soll-pr-258-linux-arm64"
      sha256 "7a44fac3ffdeee7548207b85b1e52c96c47cb4ff0467dee359f1f56816e25d58"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-258-60b520b7/soll-pr-258-linux-x64"
      sha256 "a8fe669044dd01ca0080deb3331fa2cfeed550897a59c176d2c8931a98d5f9fd"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-258"
  end

  def caveats
    <<~EOS
      Experimental build from PR #258.
      Do not use in production. The binary is installed as
      `soll-pr-258` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-258", "--help"
  end
end
