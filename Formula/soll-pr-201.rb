class SollPr201 < Formula
  desc "Soll preview build (PR #201)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.201.20525e91"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-201-20525e91/soll-pr-201-macos-arm64"
    sha256 "3c449e5c3e7bbd22217f871c57858ec1cea2139e8f51fb6282d1cbccc598b9a9"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-201-20525e91/soll-pr-201-linux-arm64"
      sha256 "1cd8a115ada2e02144e6e431c6677cdb89121161b3b4c692a4c7326397c086f6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-201-20525e91/soll-pr-201-linux-x64"
      sha256 "327ed9f3ef7798281e4b5c63b1fee979ee9dfba2e21fb3394044e7583d5feab5"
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
