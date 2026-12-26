class SollPr275 < Formula
  desc "Soll preview build (PR #275)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.275.42dbe563"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-275-42dbe563/soll-pr-275-macos-arm64"
    sha256 "13cedb09d37fd56b2511160ccfde51116e9e05d68925f2726a235c381708e8c1"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-275-42dbe563/soll-pr-275-linux-arm64"
      sha256 "229012970c25b35c7d9ad92fced296a20c6b9e583727fd464aa9d114d31c098b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-275-42dbe563/soll-pr-275-linux-x64"
      sha256 "8737e9ab8f64879324a02d13ce67b9209a99f15f3471d2d3394530ed0b3a1f2d"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-275"
  end

  def caveats
    <<~EOS
      Experimental build from PR #275.
      Do not use in production. The binary is installed as
      `soll-pr-275` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-275", "--help"
  end
end
