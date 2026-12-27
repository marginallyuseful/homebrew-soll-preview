class SollPr325 < Formula
  desc "Soll preview build (PR #325)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.325.c7cf2388"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-c7cf2388/soll-pr-325-macos-arm64"
    sha256 "909cfb048fc833a04e31c26e31c7defb8ce83bf33b2ffa679ece053476c5b3f4"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-c7cf2388/soll-pr-325-linux-arm64"
      sha256 "7f0888fe666b1bd4fa957bd6f6a1ec0f8e1bdbd1e3c87ce5b292d91a44cfaef7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-c7cf2388/soll-pr-325-linux-x64"
      sha256 "e093b1b04548aa1a451f073a1104c053971a17d9734596376ebee3a99c6e1b9a"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-325"
  end

  def caveats
    <<~EOS
      Experimental build from PR #325.
      Do not use in production. The binary is installed as
      `soll-pr-325` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-325", "--help"
  end
end
