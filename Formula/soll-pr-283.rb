class SollPr283 < Formula
  desc "Soll preview build (PR #283)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.283.6bd8f1b0"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-283-6bd8f1b0/soll-pr-283-macos-arm64"
    sha256 "6f499a6c6e5851c13d722d1bff748314fc14738c4a740b16e747866dce3f25ba"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-283-6bd8f1b0/soll-pr-283-linux-arm64"
      sha256 "63fc0869f486720fcf383052ca0929a8ad5b89910da19ee4dbad73535073d7e3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-283-6bd8f1b0/soll-pr-283-linux-x64"
      sha256 "dea7f7a5cf279000c180e6030c455295907cbcaaf846ddcd5c10b62cfa8516bc"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-283"
  end

  def caveats
    <<~EOS
      Experimental build from PR #283.
      Do not use in production. The binary is installed as
      `soll-pr-283` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-283", "--help"
  end
end
