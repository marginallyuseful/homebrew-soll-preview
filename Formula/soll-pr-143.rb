class SollPr143 < Formula
  desc "Soll preview build (PR #143)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.143.7366dde0"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-7366dde0/soll-pr-143-macos-arm64"
    sha256 "e5896c856bc2253660f8e5c4460c27d106da8fd7614be08e5e331788debf6d5f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-7366dde0/soll-pr-143-linux-arm64"
      sha256 "271d76ca8ba06a670da270c487230309611813cd618e9cdcb0fd7eeacf6ba49a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-143-7366dde0/soll-pr-143-linux-x64"
      sha256 "9642f50639ced7dc6c6973362482dbacb13c88f1a18ec68ff04fe9c0cb0a07fb"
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
