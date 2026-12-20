class SollPr225 < Formula
  desc "Soll preview build (PR #225)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.225.9f88c3e1"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-225-9f88c3e1/soll-pr-225-macos-arm64"
    sha256 "242d602412740fee60f16c17afd5f9f3c39db948308cca11b60a6457d03928f8"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-225-9f88c3e1/soll-pr-225-linux-arm64"
      sha256 "53369ef3ce6d60bbe5134361da96a6251aabc287dd308467a8bb0c486ae80a77"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-225-9f88c3e1/soll-pr-225-linux-x64"
      sha256 "a133bcb2a860d8585120abaebf8f039116e99fd6c1d5b0fb899ec051d8c5e9e8"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-225"
  end

  def caveats
    <<~EOS
      Experimental build from PR #225.
      Do not use in production. The binary is installed as
      `soll-pr-225` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-225", "--help"
  end
end
