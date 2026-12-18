class SollPr149 < Formula
  desc "Soll preview build (PR #149)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.149.ff5ab703"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-149-ff5ab703/soll-pr-149-macos-arm64"
    sha256 "219ad886f65039cca8add0c6c4cdb99abe201dda31574c99928191e58bdab5aa"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-149-ff5ab703/soll-pr-149-linux-arm64"
      sha256 "999e1c0a1097b4c672adc31ca0d3bd661ee7a8efdae2be9775e9e816c3b7b39b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-149-ff5ab703/soll-pr-149-linux-x64"
      sha256 "5c95ebf122a5792b796a463c3b1867c4c62e3f702b928972cbee3f88d87814ce"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-149"
  end

  def caveats
    <<~EOS
      Experimental build from PR #149.
      Do not use in production. The binary is installed as
      `soll-pr-149` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-149", "--help"
  end
end
