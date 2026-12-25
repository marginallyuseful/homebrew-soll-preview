class SollPr265 < Formula
  desc "Soll preview build (PR #265)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.265.5a5e50f9"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-265-5a5e50f9/soll-pr-265-macos-arm64"
    sha256 "3298fc2679fd8ec4e2c8d9c643ca3324f7cb6cd7b5a3406a2108ea240f1b306a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-265-5a5e50f9/soll-pr-265-linux-arm64"
      sha256 "3574f730b237a9ba4b7249cac472bb36fb706fb99475c2423c2ca6abec132c76"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-265-5a5e50f9/soll-pr-265-linux-x64"
      sha256 "db07f79f1d36bf400d5f0b1d0dcc697176a293352cded306440a901e523e3da5"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-265"
  end

  def caveats
    <<~EOS
      Experimental build from PR #265.
      Do not use in production. The binary is installed as
      `soll-pr-265` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-265", "--help"
  end
end
