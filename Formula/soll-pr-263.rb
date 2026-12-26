class SollPr263 < Formula
  desc "Soll preview build (PR #263)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.263.a9db9c8c"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-a9db9c8c/soll-pr-263-macos-arm64"
    sha256 "faaec916d6ad52bd0fe664a528f015326084c5e1d8e46803249b127938e545eb"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-a9db9c8c/soll-pr-263-linux-arm64"
      sha256 "922e32560422c052246c3dae02372be4818b2ddb446ece5ffa19e72e5d6502b2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-263-a9db9c8c/soll-pr-263-linux-x64"
      sha256 "32b8cbf89391ef1b4afa5288753a1c1128389cceb42d4f0d6c5fad2f863ca882"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-263"
  end

  def caveats
    <<~EOS
      Experimental build from PR #263.
      Do not use in production. The binary is installed as
      `soll-pr-263` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-263", "--help"
  end
end
