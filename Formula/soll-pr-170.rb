class SollPr170 < Formula
  desc "Soll preview build (PR #170)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.170.0623cad9"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-0623cad9/soll-pr-170-macos-arm64"
    sha256 "cfd63d1d3124ee5466f081b35a8d586fe40bbf0e826a4504ec3092caeda12782"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-0623cad9/soll-pr-170-linux-arm64"
      sha256 "131f809ce90bf2e93a19ede64b881bc7bef49919d06d6da757aa5dca82518ab5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-0623cad9/soll-pr-170-linux-x64"
      sha256 "8f2e0b1e4c44ccc27187bb36d6b9eb621083159da056c944018666bb3c8ad00d"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-170"
  end

  def caveats
    <<~EOS
      Experimental build from PR #170.
      Do not use in production. The binary is installed as
      `soll-pr-170` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-170", "--help"
  end
end
