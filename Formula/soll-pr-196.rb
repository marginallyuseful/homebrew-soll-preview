class SollPr196 < Formula
  desc "Soll preview build (PR #196)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.196.06c137ce"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-196-06c137ce/soll-pr-196-macos-arm64"
    sha256 "e1f2a8b2b67f58358d7fa23b6bbb7d1f39f4aaf5e9c9aa7c2e92020398a12e87"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-196-06c137ce/soll-pr-196-linux-arm64"
      sha256 "6b0bca2d4e07b3580a648eac57d74ebc554ec28a8c76067e45a9ac326f637a81"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-196-06c137ce/soll-pr-196-linux-x64"
      sha256 "2850933d0958c834f782b546ce2fa26fc4c185fa9f8e7473a40589c2be5a9563"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-196"
  end

  def caveats
    <<~EOS
      Experimental build from PR #196.
      Do not use in production. The binary is installed as
      `soll-pr-196` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-196", "--help"
  end
end
