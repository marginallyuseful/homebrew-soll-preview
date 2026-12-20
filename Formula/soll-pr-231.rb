class SollPr231 < Formula
  desc "Soll preview build (PR #231)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.231.9a347c24"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-231-9a347c24/soll-pr-231-macos-arm64"
    sha256 "789621c66a15e2b63f738c05e0fa7930e3e25a5593dfebbc86ee6541bb4f15a6"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-231-9a347c24/soll-pr-231-linux-arm64"
      sha256 "4b801fda7a7f7f29f460b47153ffadf591f775c58b6077232b470cd5af694033"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-231-9a347c24/soll-pr-231-linux-x64"
      sha256 "a25c654f67f514413339343b2e2ca8ac1b053ee8cbcd4141e890ed6bf1f8d344"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-231"
  end

  def caveats
    <<~EOS
      Experimental build from PR #231.
      Do not use in production. The binary is installed as
      `soll-pr-231` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-231", "--help"
  end
end
