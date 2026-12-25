class SollPr264 < Formula
  desc "Soll preview build (PR #264)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.264.232f0efd"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-264-232f0efd/soll-pr-264-macos-arm64"
    sha256 "ac52fc0c637028a199c8cb1c22d3082804adbc0cc49ef6311ba1135243a3134d"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-264-232f0efd/soll-pr-264-linux-arm64"
      sha256 "662870d5bc12da1341ef15dc3fdaebf35333d27970d6b3bd7f7c861de5a59ccd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-264-232f0efd/soll-pr-264-linux-x64"
      sha256 "88bec74ed0ef5209b4060bbac182e4def1a05d96aab9274b54ce2c00c4d167f4"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-264"
  end

  def caveats
    <<~EOS
      Experimental build from PR #264.
      Do not use in production. The binary is installed as
      `soll-pr-264` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-264", "--help"
  end
end
