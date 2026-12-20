class SollPr197 < Formula
  desc "Soll preview build (PR #197)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.197.a0050d10"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-197-a0050d10/soll-pr-197-macos-arm64"
    sha256 "70e24911ea9d0e320ba13b524dba7a7665611f648fd18d6d7cacb3c1ce9bcebc"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-197-a0050d10/soll-pr-197-linux-arm64"
      sha256 "1d6fc22ed2e9a6f050f09bafc218f3b304ef83eed2bc85ababaf239fcb5af508"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-197-a0050d10/soll-pr-197-linux-x64"
      sha256 "836f712489341a249963ff39563c7f269b520e9d3e528da6ec90699a98cdb60d"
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
