class SollPr249 < Formula
  desc "Soll preview build (PR #249)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.249.19195f3e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-249-19195f3e/soll-pr-249-macos-arm64"
    sha256 "d2ad89ddb263342a3a699b181b8175a15b83ec03a22a5f9f3adb47a5503cf303"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-249-19195f3e/soll-pr-249-linux-arm64"
      sha256 "8394ccfbfcd8ee3faed3cf77f4fd71e8ced22e07d8d43f199a3e81590a0958bd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-249-19195f3e/soll-pr-249-linux-x64"
      sha256 "1330334da9dfb9750efe8bb875424f24e5ad25bf62f5ef750845fb385f5f210e"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-249"
  end

  def caveats
    <<~EOS
      Experimental build from PR #249.
      Do not use in production. The binary is installed as
      `soll-pr-249` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-249", "--help"
  end
end
