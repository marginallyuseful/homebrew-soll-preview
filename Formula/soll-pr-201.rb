class SollPr201 < Formula
  desc "Soll preview build (PR #201)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.201.5dfe7f59"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-201-5dfe7f59/soll-pr-201-macos-arm64"
    sha256 "038f239d53c314e762bc01d8552b4519d054eb7e7ce018ae40569705deeffa00"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-201-5dfe7f59/soll-pr-201-linux-arm64"
      sha256 "7e8f2063e981a4028cce73d4f9b78c737c448f5923fba97ee43f42a91efda2e9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-201-5dfe7f59/soll-pr-201-linux-x64"
      sha256 "10c53f6b184ae3778160fba33ae0ef0069f4a57b65096ac56bdef5323eb7f2aa"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-201"
  end

  def caveats
    <<~EOS
      Experimental build from PR #201.
      Do not use in production. The binary is installed as
      `soll-pr-201` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-201", "--help"
  end
end
