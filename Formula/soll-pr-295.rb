class SollPr295 < Formula
  desc "Soll preview build (PR #295)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.295.519ef312"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-295-519ef312/soll-pr-295-macos-arm64"
    sha256 "cf609fd9cd30697b1e3122bd8e0457d192a4f3a16db1ebdb580255d10ea19d43"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-295-519ef312/soll-pr-295-linux-arm64"
      sha256 "a9a97a43cbf99ab1195d3987006d2a7f5cc97c01e0258c1d5b32a69f79e9438d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-295-519ef312/soll-pr-295-linux-x64"
      sha256 "703412519b851f83fed0018e69d672c6879c5eedab4ce1347289addcf83773f0"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-295"
  end

  def caveats
    <<~EOS
      Experimental build from PR #295.
      Do not use in production. The binary is installed as
      `soll-pr-295` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-295", "--help"
  end
end
