class SollPr302 < Formula
  desc "Soll preview build (PR #302)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.302.becf6d8e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-302-becf6d8e/soll-pr-302-macos-arm64"
    sha256 "8fd96ad4af1120d89c07022179d3b9395f37165c2d5447ab0023751e02d9145e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-302-becf6d8e/soll-pr-302-linux-arm64"
      sha256 "95e058c0699c9a38af80bcef40844f4e77f630e15177800a06f3863555af0123"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-302-becf6d8e/soll-pr-302-linux-x64"
      sha256 "181d94e41b55c71db4af56494b6a36f9236d6f1779c174b547dfe898bf4b0f8c"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-302"
  end

  def caveats
    <<~EOS
      Experimental build from PR #302.
      Do not use in production. The binary is installed as
      `soll-pr-302` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-302", "--help"
  end
end
