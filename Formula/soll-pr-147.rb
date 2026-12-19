class SollPr147 < Formula
  desc "Soll preview build (PR #147)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.147.5ee44ae9"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-5ee44ae9/soll-pr-147-macos-arm64"
    sha256 "8330ffaed1e773b9da25703b19da802d601f8b8b5c6931c41d655620814caf12"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-5ee44ae9/soll-pr-147-linux-arm64"
      sha256 "d5bff771de3ed0dc71458b5e66c7ff152b953b11256b351a73109c9b42fd7c80"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-5ee44ae9/soll-pr-147-linux-x64"
      sha256 "771732fdf4c7f01fe19c3b61a49b6c693d929ee32568bed8b46515fb073d1bdf"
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
