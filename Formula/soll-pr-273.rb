class SollPr273 < Formula
  desc "Soll preview build (PR #273)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.273.2bbccf05"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-273-2bbccf05/soll-pr-273-macos-arm64"
    sha256 "5def0da816dc1f7b9b7ec3a186f31711934b69d0eb76f54afe721693e3b4992b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-273-2bbccf05/soll-pr-273-linux-arm64"
      sha256 "1b42f18059f1ac34b6e9df9d69aec31198c61530a14b8467d7687f380c412956"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-273-2bbccf05/soll-pr-273-linux-x64"
      sha256 "27a02c96f21321b24a0f255017a944fe0916bdb1d494ddd43ddaf9ba68826298"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-273"
  end

  def caveats
    <<~EOS
      Experimental build from PR #273.
      Do not use in production. The binary is installed as
      `soll-pr-273` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-273", "--help"
  end
end
