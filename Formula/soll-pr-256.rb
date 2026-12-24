class SollPr256 < Formula
  desc "Soll preview build (PR #256)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.256.f381c692"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-256-f381c692/soll-pr-256-macos-arm64"
    sha256 "b628cb0d2e5da3828f03fc42e736bc000349490800b62b71a78bf6c7f0eb5648"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-256-f381c692/soll-pr-256-linux-arm64"
      sha256 "ee4918fca04b47a197a6911711501dac4e4e0371244395320680987934878947"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-256-f381c692/soll-pr-256-linux-x64"
      sha256 "542484c064be7da604b5c5b5e350df6fe9dfa3fbe52fcdb5ba7446df7b87deea"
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
