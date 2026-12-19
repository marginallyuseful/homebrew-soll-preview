class SollPr150 < Formula
  desc "Soll preview build (PR #150)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.150.156100ce"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-150-156100ce/soll-pr-150-macos-arm64"
    sha256 "6fb97c9472cffe40a25718391f170d5d7109ff56969edcac07a47f1405127dec"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-150-156100ce/soll-pr-150-linux-arm64"
      sha256 "86549c5fa678d7dd96644c0dc9c92c8cd906238be7c63f8dc614be7bb81bcd28"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-150-156100ce/soll-pr-150-linux-x64"
      sha256 "8db8500e142d19f929d79ffceafb3ea268dc691f15670af689135139a2e218a9"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-150"
  end

  def caveats
    <<~EOS
      Experimental build from PR #150.
      Do not use in production. The binary is installed as
      `soll-pr-150` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-150", "--help"
  end
end
