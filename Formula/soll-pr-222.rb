class SollPr222 < Formula
  desc "Soll preview build (PR #222)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.222.e8631159"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-222-e8631159/soll-pr-222-macos-arm64"
    sha256 "20fe0569b1fd6beca153350226a23ee371df42436d2aea67199193535cd3657a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-222-e8631159/soll-pr-222-linux-arm64"
      sha256 "ba379e83a2402afd0ebfcd1a168d16f74559cad68797a2cfe2919c733d11ba2d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-222-e8631159/soll-pr-222-linux-x64"
      sha256 "516efe76c14e8eb4b8f528b476bc5b0746504edf527fd7e536b9d166e3094cd7"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-222"
  end

  def caveats
    <<~EOS
      Experimental build from PR #222.
      Do not use in production. The binary is installed as
      `soll-pr-222` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-222", "--help"
  end
end
