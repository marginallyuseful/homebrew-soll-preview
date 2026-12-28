class SollPr263 < Formula
  desc "Soll preview build (PR #263)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.263.dc31018a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-dc31018a/soll-pr-263-macos-arm64"
    sha256 "959ea4e82ef8576a218dec0fbe5db59329103c0ae80731a1ff98186627e4d251"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-dc31018a/soll-pr-263-linux-arm64"
      sha256 "e05a5d0a13cf6b49694ccb28fccb8b671ccc92bb337e309bc2ea664bfdd2f7b3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-dc31018a/soll-pr-263-linux-x64"
      sha256 "6d64c54ad1dcf71afd885f3579ae0d3df4593f6afb3527621eb10344e9ea96f3"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-263"
  end

  def caveats
    <<~EOS
      Experimental build from PR #263.
      Do not use in production. The binary is installed as
      `soll-pr-263` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-263", "--help"
  end
end
