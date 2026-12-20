class SollPr231 < Formula
  desc "Soll preview build (PR #231)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.231.a211ef0d"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-231-a211ef0d/soll-pr-231-macos-arm64"
    sha256 "ff18eee162a2e76eff2605dcff1226890ff4ccb1d0942b47a298ac79042a1ac8"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-231-a211ef0d/soll-pr-231-linux-arm64"
      sha256 "7d6ba93a5cb1c971773b749ee6992f33a30f5c0a2f3e528ba2e5053c58e989eb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-231-a211ef0d/soll-pr-231-linux-x64"
      sha256 "aacd175b6d5e87f0fa1a325a4484f69519c7a09fe552f7a3ac30e31736b0e2e3"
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
