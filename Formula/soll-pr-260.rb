class SollPr260 < Formula
  desc "Soll preview build (PR #260)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.260.7138be23"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-260-7138be23/soll-pr-260-macos-arm64"
    sha256 "f7fc3b87d8302adc309afc6f986af8b14dfd9144e36ff0b479f40506349ebab9"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-260-7138be23/soll-pr-260-linux-arm64"
      sha256 "d3b059ce5f5e15cd2c12611d17cff0045a0d3aa6eaad60bf39d6dababe08fbc8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-260-7138be23/soll-pr-260-linux-x64"
      sha256 "9a2ec9e8b46e98f9b2495fc2c6677aa217b09f41d13be7926f6046257f100139"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-260"
  end

  def caveats
    <<~EOS
      Experimental build from PR #260.
      Do not use in production. The binary is installed as
      `soll-pr-260` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-260", "--help"
  end
end
