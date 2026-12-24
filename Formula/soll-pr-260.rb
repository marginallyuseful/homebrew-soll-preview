class SollPr260 < Formula
  desc "Soll preview build (PR #260)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.260.1c937d35"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-260-1c937d35/soll-pr-260-macos-arm64"
    sha256 "8a21304d0338edf8f74e62af52fc605f8b23972d430dfb83cdd3ff43ea424224"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-260-1c937d35/soll-pr-260-linux-arm64"
      sha256 "be4994cbeeb54e9c571e9f839dced79c360083baa1ddecdb82bcf20aa148b2b4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-260-1c937d35/soll-pr-260-linux-x64"
      sha256 "aece93e35e953cf1a63e5c7ab3c11bf359002058b5a09f557d27af554523bc40"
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
