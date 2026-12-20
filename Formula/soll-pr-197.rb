class SollPr197 < Formula
  desc "Soll preview build (PR #197)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.197.b5e1aa91"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-197-b5e1aa91/soll-pr-197-macos-arm64"
    sha256 "1c3bd994e038c22cb2b78e8c28987050ab4f112d7a60529a0c98841df1253007"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-197-b5e1aa91/soll-pr-197-linux-arm64"
      sha256 "9ff7bd00a3d490fe438a7b72f10c195440010cfc62512bf728438832d734e643"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-197-b5e1aa91/soll-pr-197-linux-x64"
      sha256 "2bbd243b0ccc68ebb07f249554b9463c83991f784a30bda59c19cf98bf6d0e16"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-197"
  end

  def caveats
    <<~EOS
      Experimental build from PR #197.
      Do not use in production. The binary is installed as
      `soll-pr-197` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-197", "--help"
  end
end
