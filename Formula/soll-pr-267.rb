class SollPr267 < Formula
  desc "Soll preview build (PR #267)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.267.b85a48c2"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-267-b85a48c2/soll-pr-267-macos-arm64"
    sha256 "c64581b2f9d86126a34af78941f680eccb24911e4e98fd69cba3a495b9311b56"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-267-b85a48c2/soll-pr-267-linux-arm64"
      sha256 "e5114450041339730a4e5c66321e4644a0902b204cd5207cacabede0b83ae9e6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-267-b85a48c2/soll-pr-267-linux-x64"
      sha256 "a1a9a609db4f213686374fe8278a0e233b9f3b15b98cc463ba3f703e987e2446"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-267"
  end

  def caveats
    <<~EOS
      Experimental build from PR #267.
      Do not use in production. The binary is installed as
      `soll-pr-267` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-267", "--help"
  end
end
