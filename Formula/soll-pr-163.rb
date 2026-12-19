class SollPr163 < Formula
  desc "Soll preview build (PR #163)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.163.a7a24ce5"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-163-a7a24ce5/soll-pr-163-macos-arm64"
    sha256 "19d649936739ad4e5b7a20aa9c8a47f75f6df04a800375323ba6ee2b3d037080"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-163-a7a24ce5/soll-pr-163-linux-arm64"
      sha256 "ece0f43eec2e05c9fb0bac59d9fe7094e44bb9b16e5ac332d72b4af5cd0dc778"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-163-a7a24ce5/soll-pr-163-linux-x64"
      sha256 "2e820971e28dd3bf7bb2d77be11b8ca6195651866d780e66179771ad431f1a43"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-163"
  end

  def caveats
    <<~EOS
      Experimental build from PR #163.
      Do not use in production. The binary is installed as
      `soll-pr-163` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-163", "--help"
  end
end
