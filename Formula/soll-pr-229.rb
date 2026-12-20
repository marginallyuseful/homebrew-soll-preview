class SollPr229 < Formula
  desc "Soll preview build (PR #229)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.229.f54ae680"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-229-f54ae680/soll-pr-229-macos-arm64"
    sha256 "a3b45617792ab44cac427efc2faaca979182b31032898355be4ec9a122e2cdd2"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-229-f54ae680/soll-pr-229-linux-arm64"
      sha256 "93f576f5b7d89155f824a7b403a1e5f0854feaad9454d47584944b4dd7320da8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-229-f54ae680/soll-pr-229-linux-x64"
      sha256 "152645ee63d292140ccc4f46e0d280554bbf49036b024af4406efccc4ccc5cdd"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-229"
  end

  def caveats
    <<~EOS
      Experimental build from PR #229.
      Do not use in production. The binary is installed as
      `soll-pr-229` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-229", "--help"
  end
end
