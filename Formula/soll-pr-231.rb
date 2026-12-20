class SollPr231 < Formula
  desc "Soll preview build (PR #231)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.231.371c4683"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-231-371c4683/soll-pr-231-macos-arm64"
    sha256 "ed811792dd66e49ef83f9a5636e724fbab15e274c42764a75644ea016a4c0af5"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-231-371c4683/soll-pr-231-linux-arm64"
      sha256 "af55de5873bcb737a25ce13cc0a351db84f9933f74d68078e5c7183dc84581fa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-231-371c4683/soll-pr-231-linux-x64"
      sha256 "45993b1ac0d5190ac4ba0b2bb52f105f8c0e12eee6338b89c44e5c7e17beb961"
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
