class SollPr305 < Formula
  desc "Soll preview build (PR #305)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.305.762911c4"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-305-762911c4/soll-pr-305-macos-arm64"
    sha256 "685dfb1304b2af69652a7a056cfe6de4a4ce6c29f7802d211f0932f1c22e51eb"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-305-762911c4/soll-pr-305-linux-arm64"
      sha256 "6e2e8b8696a6ce883c98a9da0c093a60fa59417a548f55c47d54a6bc574b5da5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-305-762911c4/soll-pr-305-linux-x64"
      sha256 "b50f4f76b90c70d5b7d983226a3264bf03f1ea51783836a9a89e7bcb458d3ec2"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-305"
  end

  def caveats
    <<~EOS
      Experimental build from PR #305.
      Do not use in production. The binary is installed as
      `soll-pr-305` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-305", "--help"
  end
end
