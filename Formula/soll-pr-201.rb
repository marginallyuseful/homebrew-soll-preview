class SollPr201 < Formula
  desc "Soll preview build (PR #201)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.201.faa064bb"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-201-faa064bb/soll-pr-201-macos-arm64"
    sha256 "3eabfeb5c26f71c37ca713b237ea7961110d4be88c61c92c881eb30acfe17896"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-201-faa064bb/soll-pr-201-linux-arm64"
      sha256 "6e861890edb486394df18c6d3633b87e80d21a8f23a2075b39a959a753c79e95"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-201-faa064bb/soll-pr-201-linux-x64"
      sha256 "3e3d1e0ff0d58cb1b7ca4912dacbb3d3bd57ed9aad6a658e609e7ee49e2294c7"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-201"
  end

  def caveats
    <<~EOS
      Experimental build from PR #201.
      Do not use in production. The binary is installed as
      `soll-pr-201` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-201", "--help"
  end
end
