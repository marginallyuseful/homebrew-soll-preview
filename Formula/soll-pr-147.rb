class SollPr147 < Formula
  desc "Soll preview build (PR #147)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.147.3ee3a1c9"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-3ee3a1c9/soll-pr-147-macos-arm64"
    sha256 "c140f3829aabf7a3061165bf0e3929fedc62c965e0bef6b46928a59fba320d2c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-3ee3a1c9/soll-pr-147-linux-arm64"
      sha256 "8de96bf7c322c51334c8b5852b90e87d0358f9b9324fd01673f496170fc3aa9d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-147-3ee3a1c9/soll-pr-147-linux-x64"
      sha256 "dac93881cf7d41d264f4698b5705f90ed10a4ff17cff3574adde6859b28413e4"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-147"
  end

  def caveats
    <<~EOS
      Experimental build from PR #147.
      Do not use in production. The binary is installed as
      `soll-pr-147` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-147", "--help"
  end
end
