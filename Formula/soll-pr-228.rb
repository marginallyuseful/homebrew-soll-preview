class SollPr228 < Formula
  desc "Soll preview build (PR #228)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.228.0175333a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-228-0175333a/soll-pr-228-macos-arm64"
    sha256 "3eb48e601fa9a98b2b18e612de12dfd7305fa93d91d65dec84fe014a0b161da7"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-228-0175333a/soll-pr-228-linux-arm64"
      sha256 "18b8831698f8b673d50d5ea3d9756f6239f13200dab69296dfba6d96e439c1ce"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-228-0175333a/soll-pr-228-linux-x64"
      sha256 "d51e127ec8813005cfcfc37ca3c9d35ffda1eecdfbdb9bf26522256c2bbd2560"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-228"
  end

  def caveats
    <<~EOS
      Experimental build from PR #228.
      Do not use in production. The binary is installed as
      `soll-pr-228` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-228", "--help"
  end
end
