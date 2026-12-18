class SollPr143 < Formula
  desc "Soll preview build (PR #143)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.143.2b68cfaa"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-2b68cfaa/soll-pr-143-macos-arm64"
    sha256 "6ec368ec7472e429fd8883cf1ed16e3f3fc1f8ade5d969577f04e04a42c22f10"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-2b68cfaa/soll-pr-143-linux-arm64"
      sha256 "533c989ce647fa38fb874899c6621a4cae7dc133b6205e53799b70d7f09b8c8e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-2b68cfaa/soll-pr-143-linux-x64"
      sha256 "4d90bb3b13e2eb4136beb50beed84c3994debecfa9cb14db84535ebc2857fe13"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-143"
  end

  def caveats
    <<~EOS
      Experimental build from PR #143.
      Do not use in production. The binary is installed as
      `soll-pr-143` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-143", "--help"
  end
end
