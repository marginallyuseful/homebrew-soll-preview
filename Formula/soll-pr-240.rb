class SollPr240 < Formula
  desc "Soll preview build (PR #240)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.240.b737b4ca"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-240-b737b4ca/soll-pr-240-macos-arm64"
    sha256 "83d8dafc5fc4c979eeb7b53bf503a9c921b75cff4476686107a7066970c0fba6"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-240-b737b4ca/soll-pr-240-linux-arm64"
      sha256 "4fe06e5818ccb9cc945dedaec0ccf9bf0514dc1d702138362d756f9c48e5684b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-240-b737b4ca/soll-pr-240-linux-x64"
      sha256 "383def36ab38d6dd0e0e1854e21b574824727bc37e7701e293283c705a9e8f88"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-240"
  end

  def caveats
    <<~EOS
      Experimental build from PR #240.
      Do not use in production. The binary is installed as
      `soll-pr-240` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-240", "--help"
  end
end
