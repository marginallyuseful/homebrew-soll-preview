class SollPr302 < Formula
  desc "Soll preview build (PR #302)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.302.60ab1fb7"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-302-60ab1fb7/soll-pr-302-macos-arm64"
    sha256 "83685448c4668e638456e8b9b52f18b047e68ea5b4e775b71a7dc7bd75011a24"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-302-60ab1fb7/soll-pr-302-linux-arm64"
      sha256 "b471e36b83c1806456c3481dde7343f577f7c3f1bf9d657f2cf85ba4e0ce6603"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-302-60ab1fb7/soll-pr-302-linux-x64"
      sha256 "489ff5b57a5d583397e4a967a109828a80ec18ee6f3d3aaf60558f6d489736d2"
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
