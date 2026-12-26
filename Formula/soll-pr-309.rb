class SollPr309 < Formula
  desc "Soll preview build (PR #309)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.309.2fe5213d"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-309-2fe5213d/soll-pr-309-macos-arm64"
    sha256 "1693a027d96ae0a5865aaf048b6a501a506694cd52837be6caf387cc53d978a5"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-309-2fe5213d/soll-pr-309-linux-arm64"
      sha256 "a1ab87afa5b58b93b5aa3d8f12f16649fb1da8cc57219634fb8fc687a21514ae"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-309-2fe5213d/soll-pr-309-linux-x64"
      sha256 "41f104a876687bdf73f8c2d6c5fd4970d0d0b9fd118bf51e99644a8cae302542"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-309"
  end

  def caveats
    <<~EOS
      Experimental build from PR #309.
      Do not use in production. The binary is installed as
      `soll-pr-309` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-309", "--help"
  end
end
