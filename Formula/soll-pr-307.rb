class SollPr307 < Formula
  desc "Soll preview build (PR #307)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.307.48e1374d"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-307-48e1374d/soll-pr-307-macos-arm64"
    sha256 "6f7344d978426daff398b7f6783a010e1c07499ce3f16eea5a6570bc7c570769"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-307-48e1374d/soll-pr-307-linux-arm64"
      sha256 "462adad2f1f1086abd8911606671b63d339cc6bb0b7f65a9acce5b52cdc8a65b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-307-48e1374d/soll-pr-307-linux-x64"
      sha256 "aae1866fbf125bbe24f52e198244ea8f8da5bbfbbc7edca156aa15fa2cbd1f90"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-307"
  end

  def caveats
    <<~EOS
      Experimental build from PR #307.
      Do not use in production. The binary is installed as
      `soll-pr-307` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-307", "--help"
  end
end
