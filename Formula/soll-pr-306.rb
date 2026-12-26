class SollPr306 < Formula
  desc "Soll preview build (PR #306)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.306.46a719f0"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-306-46a719f0/soll-pr-306-macos-arm64"
    sha256 "b81512246cb6002f07f6600eebae64a7db5a938a4c7de677ef3065e6953b73a2"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-306-46a719f0/soll-pr-306-linux-arm64"
      sha256 "0b201f824ba45d9aa53e63cbc51623d9b78e1e1ad4027cf841345a365cecd070"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-306-46a719f0/soll-pr-306-linux-x64"
      sha256 "c17d56d3beb97cf689ceab4ff52142c5553aac8909af64ae25126891874dc895"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-306"
  end

  def caveats
    <<~EOS
      Experimental build from PR #306.
      Do not use in production. The binary is installed as
      `soll-pr-306` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-306", "--help"
  end
end
