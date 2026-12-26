class SollPr263 < Formula
  desc "Soll preview build (PR #263)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.263.87e94d4b"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-87e94d4b/soll-pr-263-macos-arm64"
    sha256 "75a2c0dcbd1eaf2cd69fae519b269f7d02a6b9af56a4841c32b1e6a1b1b481a6"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-87e94d4b/soll-pr-263-linux-arm64"
      sha256 "c9dc43c37aa2a87849f6a731d6babbe97adab00644bafa35835c8060587e34f6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-87e94d4b/soll-pr-263-linux-x64"
      sha256 "8845ca129d60cbf7c223add432a4955a873507495c51f4784e123ad0106c83a5"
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
