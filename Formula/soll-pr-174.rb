class SollPr174 < Formula
  desc "Soll preview build (PR #174)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.174.7543e9c7"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-174-7543e9c7/soll-pr-174-macos-arm64"
    sha256 "053dd82a8a74c65f31aabfc842e50c44e1592fed7b257ab05952d5b83cbcbf60"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-174-7543e9c7/soll-pr-174-linux-arm64"
      sha256 "df828ebf77da03a89c68c3ec1a3b3e2e066c04cfb47daf67523557d32ab0eaf7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-174-7543e9c7/soll-pr-174-linux-x64"
      sha256 "02521976ba7afcbf7024c19896efec980b82c4310746b32120305026569cfbc3"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-174"
  end

  def caveats
    <<~EOS
      Experimental build from PR #174.
      Do not use in production. The binary is installed as
      `soll-pr-174` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-174", "--help"
  end
end
