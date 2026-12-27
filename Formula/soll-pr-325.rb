class SollPr325 < Formula
  desc "Soll preview build (PR #325)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.325.8f1261f9"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-8f1261f9/soll-pr-325-macos-arm64"
    sha256 "d9aaa829edaba622e7b67371822d8cdd1c653361daa34e54304f51518dfd24a9"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-8f1261f9/soll-pr-325-linux-arm64"
      sha256 "a60a44be771c30981f9ca786c292d9d81700ff5ab356507d1109aca2f8786856"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-8f1261f9/soll-pr-325-linux-x64"
      sha256 "46818a99e8ec6fdd707b4a3ebc0984621493849a3c419e1ac4a0f83dc42a3a9c"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-325"
  end

  def caveats
    <<~EOS
      Experimental build from PR #325.
      Do not use in production. The binary is installed as
      `soll-pr-325` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-325", "--help"
  end
end
