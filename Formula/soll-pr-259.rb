class SollPr259 < Formula
  desc "Soll preview build (PR #259)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.259.ecabfcfd"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-259-ecabfcfd/soll-pr-259-macos-arm64"
    sha256 "125f5d2455dd87c93a25cfe6cbc15faec25d8c5e0228051476b78626ebf5103b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-259-ecabfcfd/soll-pr-259-linux-arm64"
      sha256 "599f7aceb058317c649e7e730a8eeb7ab759ef31959e8521014233342ded5122"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-259-ecabfcfd/soll-pr-259-linux-x64"
      sha256 "1fc4728f57f0b9a4411a163c4275d82c3be3c132249e01ba49500b3bebd4f8a6"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-259"
  end

  def caveats
    <<~EOS
      Experimental build from PR #259.
      Do not use in production. The binary is installed as
      `soll-pr-259` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-259", "--help"
  end
end
