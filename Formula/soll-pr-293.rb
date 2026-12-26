class SollPr293 < Formula
  desc "Soll preview build (PR #293)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.293.6d7a301f"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-293-6d7a301f/soll-pr-293-macos-arm64"
    sha256 "eb813318168ebf5492cf18c4fba5d3a4fa87a9fd0c3f157dae97e8f143e5b8a4"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-293-6d7a301f/soll-pr-293-linux-arm64"
      sha256 "e120a1562c9a28f2b3580cd4e46ddd556562165e6d8c75665ac6884feeb0f8c9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-293-6d7a301f/soll-pr-293-linux-x64"
      sha256 "a8124747e548aca1044cef2a98a5ac7c9bc87e2cb82de0cda677cd6b4a932f28"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-293"
  end

  def caveats
    <<~EOS
      Experimental build from PR #293.
      Do not use in production. The binary is installed as
      `soll-pr-293` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-293", "--help"
  end
end
