class SollPr147 < Formula
  desc "Soll preview build (PR #147)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.147.fa3c05c3"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-fa3c05c3/soll-pr-147-macos-arm64"
    sha256 "cdce611dc13e6836478c933c70945b83eaabd0b08a171a3a5ac7086ed1a1b62e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-fa3c05c3/soll-pr-147-linux-arm64"
      sha256 "12b1ea19f1348a13d62d50c1b6c96f71a213dc72c51a9cc1fe803cadb24169f8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-fa3c05c3/soll-pr-147-linux-x64"
      sha256 "87ed344c1b39b4d35323a9ba6efc921be8aff5d8aa92b62ebb70bc399e11ff77"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-147"
  end

  def caveats
    <<~EOS
      Experimental build from PR #147.
      Do not use in production. The binary is installed as
      `soll-pr-147` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-147", "--help"
  end
end
