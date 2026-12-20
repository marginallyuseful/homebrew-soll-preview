class SollPr229 < Formula
  desc "Soll preview build (PR #229)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.229.c02bd6c9"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-229-c02bd6c9/soll-pr-229-macos-arm64"
    sha256 "a67507733413fba38b5c2588d2d1a099361711989798c5987b70a3839012156e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-229-c02bd6c9/soll-pr-229-linux-arm64"
      sha256 "72a7807da7efd3b0af3e38f76e08b0fd4ed18a08be2bc7ea10d9cfe9b656dacc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-229-c02bd6c9/soll-pr-229-linux-x64"
      sha256 "82ad18d0d5558a597bfa92b0750054c2a78dba73158f4e45583563c9ec222506"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-229"
  end

  def caveats
    <<~EOS
      Experimental build from PR #229.
      Do not use in production. The binary is installed as
      `soll-pr-229` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-229", "--help"
  end
end
